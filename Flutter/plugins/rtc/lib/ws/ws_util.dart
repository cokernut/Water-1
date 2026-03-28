import 'dart:collection';
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:rtc/config/rtc_key.dart';
import 'package:rtc/rtc.dart';
import 'package:rtc/util/event_bus.dart';
import 'package:web_socket_channel/io.dart';

/// WebSocket状态
enum WSStatus {
  open, //已经连上可发消息
  connect, //已经连上还不能发消息
  link, // 连接中
  error, // 失败
  close, // 连接关闭
}

class WebSocketUtil with WidgetsBindingObserver {
  static final WebSocketUtil _instance = WebSocketUtil._internal();
  factory WebSocketUtil() => _instance;
  WebSocketUtil._internal() {
    Connectivity().onConnectivityChanged.listen(netWorkStateChange);
    WidgetsBinding.instance.addObserver(this);
  }

  ConnectivityResult? networkStatus; //网络状态
  AppLifecycleState? appState; //App前后台状态
  IOWebSocketChannel? webSocketChannel; // WebSocket
  WSStatus wsStatus = WSStatus.close; // socket状态
  Timer? heartBeat; // 心跳定时器
  final int heartTimes = 60000; // 心跳间隔(毫秒)
  final int timeOut = 10000; // 连接超时
  int reconnectCount = 0; // 重连计数器
  final List<int> reconnectTimeList = [100, 500, 1000, 2000, 4000, 6000, 10000, 10000, 10000, 10000]; // 重联次数与耗时
  Timer? reconnectTimer;
  Function onError = () {}; // 连接错误回调
  Function onOpen = () {}; // 连接开启回调
  Function onMessage = (msg) {}; // 接收消息回调
  Function onClose = () {}; // 接收消息回调
  Function sendHeart = () {}; // 发送心跳
  bool autoReconnect = false; //自动重联
  int lastHeartTime = 0; //最后一次心跳的时间
  Completer? completer;
  Timer? waitSuccessTimer;
  Timer? timer;
  Queue<dynamic> messageQueue = Queue();
  String url = "";

  /// 初始化WebSocket
  void initWebSocket(String url, Function onOpen, Function onMessage, Function onError, Function onClose) {
    RTC().log("WebSocket====RTC==this===util====init===$hashCode");
    if (wsStatus == WSStatus.close) {
      this.onOpen = onOpen;
      this.onMessage = onMessage;
      this.onError = onError;
      this.onClose = onClose;
      autoReconnect = true;
      //TODO：取消自动重连
      // autoReconnect = false;
      this.url = url;
      connect();
    }
  }

  //连接websocket
  connect() {
    wsStatus = WSStatus.link;
    RTC().log("WebSocket====RTC===连接url:$url===");
    int nowTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    String sign = "water_rtc";
    try {
      WebSocket.connect(url, headers: {
        "auth-sign": "",
        "auth-tms": nowTime,
        "social-sign": md5.convert(utf8.encode(sign)).toString().toLowerCase()
      }).timeout(Duration(milliseconds: timeOut)).then((webSocket) => {
        //连接成功
        webSocketChannel = IOWebSocketChannel(webSocket),
        wsStatus = WSStatus.connect,
        webSocketChannel?.stream.listen((data) {
          webSocketOnMessage(data);
        }, onError: webSocketOnError, onDone: webSocketOnDone),
        lastHeartTime = DateTime.now().millisecondsSinceEpoch, //连接后重置心跳时间
        wsOpen(),
      }, onError: (error, stack){
        RTC().log("WebSocket====RTC===connectError: ${"$error=====$stack"}");
        closeSocket();
        reconnect();
      });
    } catch(e) {
      RTC().log("WebSocket=====RTC==catch: ${e.toString()}");
      closeSocket();
      reconnect();
    }
  }

  wsOpen() {
    wsStatus = WSStatus.open; // socket状态
    onOpen();
    while(wsStatus == WSStatus.open && messageQueue.isNotEmpty && networkStatus != ConnectivityResult.none) {
      try {
        sendMessage(messageQueue.removeFirst());
      } catch (e) {
        RTC().log("WebSocket=====RTC==$e");
      }
    }
  }

  //设置自动重联
  void setAutoReconnect(bool reconnect) {
    if (!reconnect) {
      messageQueue.clear();
    }
    autoReconnect = reconnect;
  }

  /// 重连机制
  void reconnect() {
    RTC().log("WebSocket====RTC==this====util:$hashCode=====reconnect:$autoReconnect===wsStatus:$wsStatus===networkStatus:$networkStatus");
    if (autoReconnect && networkStatus != ConnectivityResult.none && wsStatus == WSStatus.close) {
      RTC().log("WebSocket====RTC==start=====reconnect");
      int countTime = reconnectCount > reconnectTimeList.length - 1 ? reconnectTimeList.last : reconnectTimeList[reconnectCount];
      //在后台重连多次然后切到前台会导致重连时间很长（比如最后一个是60秒）
      //await Future.delayed(Duration(milliseconds: countTime));
      timer?.cancel();
      timer = null;
      timer = Timer(Duration(milliseconds: countTime), () async {
        RTC().log("WebSocket====RTC==start===connect==reconnect===$reconnectCount");
        if (reconnectCount < reconnectTimeList.length - 1) {
          connect();
        } else {
          reconnectCount = 2;
          connect();
        }
        reconnectCount++;
      });
    }
  }

  /// WebSocket接收消息回调
  webSocketOnMessage(data) {
    //收取一条消息后，重置重连计数器
    timer?.cancel();
    wsStatus = WSStatus.open;
    onMessage(data);
  }

  /// WebSocket关闭连接回调
  webSocketOnDone() {
    RTC().log("WebSocket====RTC==this===util===webSocketOnDone:$hashCode===");
    onClose();
    closeSocket();
    reconnect();
  }

  /// WebSocket连接错误回调
  webSocketOnError(e) {
    RTC().log("WebSocket====RTC==this===util===webSocketOnError:$hashCode===");
    onError(e);
    closeSocket();
    reconnect();
  }

  /// 关闭WebSocket
  void closeSocket() {
    if(wsStatus != WSStatus.close) {
      RTC().log('WebSocket====RTC====closeSocket==$wsStatus');
      destroyHeartBeat();
      wsStatus = WSStatus.close;
      if (webSocketChannel != null) {
        webSocketChannel?.sink.close();
        webSocketChannel = null;
      }
    }
  }

  /// 销毁心跳
  void destroyHeartBeat() {
    if (heartBeat != null) {
      heartBeat!.cancel();
      heartBeat = null;
    }
  }

  //收到心跳
  void obtainHeartBeat() {
    lastHeartTime = DateTime.now().millisecondsSinceEpoch;
  }

  /// 初始化心跳
  void initHeartBeat(Function function) {
    sendHeart = function;
    destroyHeartBeat();
    heartBeat = Timer.periodic(Duration(milliseconds: heartTimes), (timer) {
      int indexTime = DateTime.now().millisecondsSinceEpoch - lastHeartTime; //上次心跳收到时间和这次对比
      RTC().log('WebSocket====RTC====  和上次心跳收到的间隔时间 $indexTime');
      if (indexTime > 140000) {
        //上次心跳20秒没收到
        closeSocket(); //断开重连
        reconnect();
      } else {
        sendHeart();
      }
    });
  }

  /// 发送WebSocket消息
  void sendMessage(message) async {
    if (networkStatus != ConnectivityResult.none) {
      if (wsStatus == WSStatus.open) {
        webSocketChannel?.sink.add(message);
      } else {
        RTC().log('WebSocket====RTC====sendMessage 等待重连===wsStatus:$wsStatus');
        if (wsStatus == WSStatus.link || wsStatus == WSStatus.connect) {
          //正在连接中
          messageQueue.add(message);
          return;
        } else if (autoReconnect) {
          reconnect();
          messageQueue.add(message);
        }
      }
    } else {
      if (autoReconnect) {
        messageQueue.add(message);
      }
      // 网络异常
      RTC().log('WebSocket====RTC====sendMessage 网络异常==$autoReconnect');
    }
  }

  void checkLink() {
    RTC().log('WebSocket====RTC====checkLink');
    reconnectCount = 0;
    if (autoReconnect) {
      if (wsStatus != WSStatus.open) {
        reconnect();
      } else {
        sendHeart(); //网络变化监听，主动发起一次心跳
      }
    }
  }


  ///生命周期变化时回调
  // resumed:应用可见并可响应用户操作
  // inactive:用户可见，但不可响应用户操作
  // paused:已经暂停了，用户不可见、不可操作
  // suspending：应用被挂起，此状态IOS永远不会回调
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    appState = state;
    switch (state) {
      case AppLifecycleState.inactive: // 处于这种状态的应用程序应该假设它们可能在任何时候暂停。
        RTC().log("App====rtc==可能在任何时候暂停");
        break;
      case AppLifecycleState.resumed: // 应用程序可见，前台
        RTC().log("App=====rtc===前台");
        Connectivity().checkConnectivity().then((value) => {
          networkStatus = value,
          timer?.cancel(),
          EventBus().commit(RTCKey.eventNetworkState, networkStatus),
          if (networkStatus != ConnectivityResult.none) {
            checkLink(),
          } else {
            timerConnect(),
          }
        });
        break;
      case AppLifecycleState.paused: // 应用程序不可见，后台
        RTC().log("App=====rtc===后台");
        break;
      case AppLifecycleState.detached: // 申请将暂时暂停
        RTC().log("App=====rtc===申请将暂时暂停");
        break;
    }
  }

  netWorkStateChange(ConnectivityResult result) {
    RTC().log("WebSocket====RTC===网络变化======$result");
    networkStatus = result;
    if (autoReconnect) {
      if (result == ConnectivityResult.none) {
        timer?.cancel();
        closeSocket();
      } else {
        checkLink();
      }
    }
  }

  timerConnect() {
    RTC().log('WebSocket====RTC====timerConnect');
    Timer(const Duration(milliseconds: 1000), () => {
      Connectivity().checkConnectivity().then((value) => {
        networkStatus = value,
        if (networkStatus != ConnectivityResult.none) {
          checkLink(),
        } else {
          timerConnect(),
        }
      }),
    });
  }
}
