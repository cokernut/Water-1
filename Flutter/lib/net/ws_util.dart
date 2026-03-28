import 'dart:collection';
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:crypto/crypto.dart';
import 'package:get/get.dart';
import '../config/config.dart';
import '../config/key.dart';
import '../service/user_service.dart';
import '../util/event_bus.dart';
import '../util/log_util.dart';
import 'package:web_socket_channel/io.dart';

/// WebSocket状态
enum WSStatus {
  open, //已经连上可发消息
  connect, //已经连上还不能发消息
  link, // 连接中
  error, // 失败
  close, // 连接关闭
}

class WebSocketUtil {
  static final WebSocketUtil _instance = WebSocketUtil._internal();
  factory WebSocketUtil() => _instance;
  WebSocketUtil._internal();

  ConnectivityResult? networkStatus; //网络类型
  AppLifecycleState? appState; //App前后台状态
  IOWebSocketChannel? webSocketChannel; // WebSocket
  WSStatus wsStatus = WSStatus.close; // socket状态
  Timer? heartBeat; // 心跳定时器
  final int heartTimes = 60000; // 心跳间隔(毫秒)
  final int timeOut = 8000; // 连接超时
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
    LogUtil.d("WebSocket===this===util====init===$hashCode");
    if (wsStatus == WSStatus.close) {
      this.onOpen = onOpen;
      this.onMessage = onMessage;
      this.onError = onError;
      this.onClose = onClose;
      autoReconnect = true;
      this.url = url;
      connect();
    }
  }

  //连接websocket
  connect() {
    wsStatus = WSStatus.link;
    EventBus().commit(WKey.eventWebSocketState, WSStatus.link);
    LogUtil.d("WebSocket===连接url:$url===");
    int nowTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    String sign = Get.find<UserService>().user.value.token + nowTime.toString() + Config.encryptedSalt;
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
        LogUtil.d("WebSocket====connectError: ${"$error=====$stack"}");
        closeSocket();
        reconnect();
      });
    } catch(e) {
      LogUtil.d("WebSocket====catch: ${e.toString()}");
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
        LogUtil.d("WebSocket====$e");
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
    LogUtil.d("WebSocket===this====util:$hashCode=====reconnect:$autoReconnect===wsStatus:$wsStatus===networkStatus:$networkStatus");
    if (autoReconnect &&
        Get.find<UserService>().user.value.token.isNotEmpty &&
        networkStatus != ConnectivityResult.none &&
        wsStatus == WSStatus.close) {
      LogUtil.d("WebSocket===start=====reconnect");
      int countTime = reconnectCount > reconnectTimeList.length - 1
          ? reconnectTimeList.last
          : reconnectTimeList[reconnectCount];
      //在后台重连多次然后切到前台会导致重连时间很长（比如最后一个是60秒）
      //await Future.delayed(Duration(milliseconds: countTime));
      timer?.cancel();
      timer = null;
      timer = Timer(Duration(milliseconds: countTime), () {
        LogUtil.d("WebSocket===start===connect==reconnect===$reconnectCount");
        if (autoReconnect) {
          if (reconnectCount < reconnectTimeList.length - 1) {
            connect();
          } else {
            reconnectCount = 2;
            connect();
          }
          reconnectCount++;
        }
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
    LogUtil.d("WebSocket===this===util===webSocketOnDone:$hashCode===");
    onClose();
    closeSocket();
    reconnect();
  }

  /// WebSocket连接错误回调
  webSocketOnError(e) {
    LogUtil.d("WebSocket===this===util===webSocketOnError:$hashCode===");
    onError(e);
    closeSocket();
    reconnect();
  }

  /// 关闭WebSocket
  void closeSocket() {
    if(wsStatus != WSStatus.close) {
      LogUtil.d('WebSocket====closeSocket==$wsStatus');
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
      LogUtil.d('WebSocket====  和上次心跳收到的间隔时间 $indexTime');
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
        LogUtil.d('WebSocket====sendMessage 等待重连===wsStatus:$wsStatus');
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
      LogUtil.d('WebSocket====sendMessage 网络异常==$autoReconnect');
    }
  }

  void checkLink() {
    LogUtil.d('WebSocket====checkLink');
    reconnectCount = 0;
    if (autoReconnect) {
      if (wsStatus != WSStatus.open) {
        reconnect();
      } else {
        sendHeart(); //网络变化监听，主动发起一次心跳
      }
    }
  }

  //网络变化监听
  void networkChange(ConnectivityResult result) async {
    networkStatus = result;
    LogUtil.d("WebSocket==== netWorkChange $result  wsStatus:$wsStatus");
    if (result == ConnectivityResult.none) {
      timer?.cancel();
      closeSocket();
    } else {
      checkLink();
    }
  }

  //App 前后台情况
  void appLifecycleState(AppLifecycleState state) async {
    LogUtil.d("WebSocket===this===util====appLifecycleState:$hashCode===App 前后台情况 $state==wsStatus:$wsStatus");
    appState = state;
    if (state == AppLifecycleState.resumed) {
      Connectivity().checkConnectivity().then((value) => {
        networkStatus = value,
        timer?.cancel(),
        EventBus().commit(WKey.eventNetworkState, networkStatus),
        if (networkStatus != ConnectivityResult.none) {
          checkLink(),
        } else {
          timerConnect(),
        }
      });
    }
  }

  timerConnect() {
    LogUtil.d('WebSocket====timerConnect');
    Timer(const Duration(milliseconds: 1000), () => {
      Connectivity().checkConnectivity().then((value) => {
        networkStatus = value,
        EventBus().commit(WKey.eventNetworkState, networkStatus),
        if (networkStatus != ConnectivityResult.none) {
          checkLink(),
        } else {
          timerConnect(),
        }
      }),
    });
  }
}
