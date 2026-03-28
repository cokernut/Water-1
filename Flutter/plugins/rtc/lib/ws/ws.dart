import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:protobuf/protobuf.dart';
import 'package:rtc/protocol/common.pb.dart';
import 'package:rtc/protocol/error.pb.dart';
import 'package:rtc/protocol/heartbeat.pbenum.dart';
import 'package:rtc/rtc.dart';
import 'package:rtc/util/event_bus.dart';
import 'package:rtc/util/message_util.dart';
import 'package:rtc/ws/error_manage.dart';
import 'package:rtc/ws/ws_util.dart';

class Request {
  final Function(List<int> data) onSuccess;
  final Function(int code) onError;
  final Function(int reqId) onTimeOut;
  final int mReqId;

  Request(this.onSuccess, this.onError, this.mReqId, this.onTimeOut) {
    Timer(const Duration(seconds: 10), () {
      onError(-100);
      onTimeOut(mReqId);
    });
  }
}

class WS {
  static final WS _instance = WS._internal();
  factory WS() => _instance;
  WS._internal();

  int mReqId = 100000;
  Map<int, Request> requestMap = {};
  Timer? timeOutTimer;
  String url = "";

  connect(String url) {
    RTC().log("WebSocket====RTC==this=====ws====url:$url====$hashCode===");
    WebSocketUtil().initWebSocket(url, wsOpen, wsMessage, wsError, wsClose);
  }

  void disconnect() {
    RTC().log('WebSocket====RTC===主动关闭WebSocket====wsStatus${WebSocketUtil().wsStatus}');
    timeOutTimer?.cancel();
    WebSocketUtil().setAutoReconnect(false);
    WebSocketUtil().closeSocket();
  }

  send(int moduleId, int protocolId, GeneratedMessage data,
      Function(List<int> data) onSuccess, {Function(int code)? onError, bool hasResp = true}) {
    mReqId++;
    Common message = Common.create();
    message.moduleId = moduleId;
    message.protocolId = protocolId;
    message.reqId = mReqId;
    var time = DateTime.now().millisecondsSinceEpoch;
    message.time = time.toString();
    message.data = data.writeToBuffer();
    if (hasResp) {
      requestMap[message.reqId] = Request(onSuccess, onError ?? error, mReqId, timeOut);
    }
    RTC().log('WebSocket====RTC====发送=====$moduleId====$protocolId======reqUid:${message.reqId}\n $data');
    WebSocketUtil().sendMessage(message.writeToBuffer());
  }

  //消息
  wsMessage(data) {
    // RTC().log("WebSocket====RTC==接口原始数据====$data====");
    Common message = Common.fromBuffer(data);
    if (message.moduleId == Module.IdHeartbeat.value) {
      WebSocketUtil().obtainHeartBeat();
      RTC().log("WebSocket====RTC===收到心跳返回====message");
      return;
    }
    RTC().log("WebSocket=====RTC==接口数据=======${message.moduleId}====${message.protocolId}======reqUid:${message.reqId}");
    if (message.moduleId == Module.IdError.value) {
      ErrorMsg errorMsg = ErrorMsg.fromBuffer(message.data);
      if (requestMap.containsKey(message.reqId)) {
        ErrorManager.error(errorMsg.code, requestMap[message.reqId]!.onError);
        requestMap.remove(message.reqId);
      } else {
        ErrorManager.error(errorMsg.code, error);
      }
      return;
    }
    if (requestMap.containsKey(message.reqId)) {
      requestMap[message.reqId]!.onSuccess(message.data);
      requestMap.remove(message.reqId);
    } else {
      EventBus().commit(MessageUtil.createMessageKey(message.moduleId, message.protocolId), message.data);
    }
  }

  error(int code) async {
    if (code != -100) { //超时的时候会处理
      ConnectivityResult result = await Connectivity().checkConnectivity();
      if (result == ConnectivityResult.none) {
        RTC().log("无法连接网络");
      } else {
        RTC().log("请求数据失败");
      }
    }
  }

  timeOut(int reqId) async {
    requestMap.remove(reqId);
    ConnectivityResult result = await Connectivity().checkConnectivity();
    if (result == ConnectivityResult.none) {
      RTC().log("无法连接网络");
    } else {
      RTC().log("请求超时");
    }
  }

  /// 心跳
  sendHeart() {
    RTC().log("WebSocket=====RTC==sendHeart====");
    Common message = Common.create();
    message.moduleId = Module.IdHeartbeat.value;
    message.protocolId = Heartbeat.IdReq.value;
    message.reqId = 100;
    message.time = DateTime.now().millisecondsSinceEpoch.toString();
    message.data = Empty.create().writeToBuffer();
    WebSocketUtil().sendMessage(message.writeToBuffer());
  }

  wsError(e) {
    RTC().log("WebSocket====RTC===error:${e.toString()}");
  }

  wsOpen() {
    RTC().log("WebSocket===RTC===open");
    WebSocketUtil().initHeartBeat(sendHeart);
  }

  wsClose() {
    RTC().log("WebSocket====RTC===close");
  }
}
