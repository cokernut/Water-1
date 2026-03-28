import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:protobuf/protobuf.dart';
import '../config/key.dart';
import '../net/ws_util.dart';
import '../protocol/common.pb.dart';
import '../protocol/error.pb.dart';
import '../protocol/heartbeat.pbenum.dart';
import '../util/event_bus.dart';
import '../util/log_util.dart';
import '../util/message_util.dart';

import '../widget/toast.dart';
import 'error_manage.dart';

const int timeOutCode = -100;  //超时错误码

class Request {
  final Function(List<int> data) onSuccess;
  final Function(int code) onError;
  final Function(int reqId) onTimeOut;
  final int mReqId;

  Request(this.onSuccess, this.onError, this.mReqId, this.onTimeOut) {
    Timer(const Duration(seconds: 20), () {
      onError(timeOutCode);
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

  connect(String url) {
    LogUtil.d("WebSocket===this=====ws====connect:$hashCode===");
    WebSocketUtil().initWebSocket(url, wsOpen, wsMessage, wsError, wsClose);
  }

  void disconnect() {
    LogUtil.d('WebSocket===主动关闭WebSocket====wsStatus${WebSocketUtil().wsStatus}');
    timeOutTimer?.cancel();
    WebSocketUtil().setAutoReconnect(false);
    WebSocketUtil().closeSocket();
    EventBus().commit(WKey.eventWebSocketState, WSStatus.close);
  }

  send(int moduleId, int protocolId, GeneratedMessage data,
      Function(List<int> data) onSuccess,  {Function(int code)? onError, bool hasResp = true}) {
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
    LogUtil.d('WebSocket====发送=====$moduleId====$protocolId======reqUid:${message.reqId}\n $data');
    WebSocketUtil().sendMessage(message.writeToBuffer());
  }

  //消息
  wsMessage(data) {
    // LogUtil.d("WebSocket接口原始数据====$data====");
    Common message = Common.fromBuffer(data);
    if (message.moduleId == Module.IdHeartbeat.value) {
      WebSocketUtil().obtainHeartBeat();
      LogUtil.d("WebSocket====收到心跳返回====message");
      return;
    }
    LogUtil.d("WebSocket====接口数据=======${message.moduleId}====${message.protocolId}======reqUid:${message.reqId}");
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
    if (code != timeOutCode) { //超时的时候会处理
      ConnectivityResult result = await Connectivity().checkConnectivity();
      if (result == ConnectivityResult.none) {
        Toast.showToast("无法连接网络");
      } else {
        Toast.showToast("请求数据失败");
      }
    }
  }

  timeOut(int reqId) async {
    requestMap.remove(reqId);
    ConnectivityResult result = await Connectivity().checkConnectivity();
    if (result == ConnectivityResult.none) {
      Toast.showToast("无法连接网络");
    } else {
      Toast.showToast("请求超时");
    }
  }

  /// 心跳
  sendHeart() {
    LogUtil.d("WebSocket====sendHeart====");
    Common message = Common.create();
    message.moduleId = Module.IdHeartbeat.value;
    message.protocolId = Heartbeat.IdReq.value;
    message.reqId = 100;
    message.time = DateTime.now().millisecondsSinceEpoch.toString();
    message.data = Empty.create().writeToBuffer();
    WebSocketUtil().sendMessage(message.writeToBuffer());
  }

  wsError(e) {
    LogUtil.d("WebSocket====error:${e.toString()}");
    EventBus().commit(WKey.eventWebSocketState, WSStatus.error);
  }

  wsOpen() {
    LogUtil.d("WebSocket===open");
    WebSocketUtil().initHeartBeat(sendHeart);
    EventBus().commit(WKey.eventWebSocketState, WSStatus.open);
  }

  wsClose() {
    LogUtil.d("WebSocket====close");
    EventBus().commit(WKey.eventWebSocketState, WSStatus.close);
  }
}
