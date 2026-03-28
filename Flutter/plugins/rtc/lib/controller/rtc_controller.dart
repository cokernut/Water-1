import 'package:rtc/protocol/common.pb.dart';
import 'package:rtc/protocol/signal.pb.dart';
import 'package:rtc/room/client.dart';
import 'package:rtc/rtc.dart';
import 'package:rtc/util/event_bus.dart';
import 'package:rtc/util/message_util.dart';
import 'package:rtc/ws/ws.dart';

import '../config/rtc_key.dart';
import '../model/session.dart';
import '../protocol/common.pbenum.dart';
import '../protocol/user.pb.dart';
import '../ws/ws_util.dart';

class RTCController {
  static final RTCController _instance = RTCController._internal();
  factory RTCController() => _instance;
  RTCController._internal();

  String userId = '';
  Client? client;

  addListener() {
    EventBus().addListener(RTCKey.eventWebSocketState, webSocketState);
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdPushCall.value), receiveCall);
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdCallResult.value), callResult);
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdPushHangup.value), pushHangup);
  }

  removeListener () {
    EventBus().removeListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdPushCall.value), receiveCall);
    EventBus().removeListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdCallResult.value), callResult);
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdPushHangup.value), pushHangup);
    EventBus().removeListener(RTCKey.eventWebSocketState, webSocketState);
  }

  webSocketState(arg) {
    RTC().log("eventWebSocketState=======$arg");
    if (arg == WSStatus.open) {
      GetInfoReq msgReq = GetInfoReq.create();
      GetInfoResp resp;
      WS().send(Module.IdUser.value, User.IdGetInfoReq.value, msgReq, (data) {
        resp = GetInfoResp.fromBuffer(data);
        userId = resp.userId;
        RTC().log("获取信息成功：roomId:$resp ");
      }, onError: (code) {
        RTC().log("获取信息失败");
      });
    } else if (arg == WSStatus.close) {

    } else if (arg == WSStatus.error) {

    }
  }

  //被呼叫
  Future<void> receiveCall(arg) async {
    // room = await Room.create();
    PushCall resp = PushCall.fromBuffer(arg);
    RTC().log("receiveCall======$resp ");
    if (RTC().engine?.onReceiveCall != null) {
      Session session = Session(resp.callId, resp.targetId, resp.roomId);
      RTC().engine?.onReceiveCall!(session);
    }
  }

  //呼叫结果
  Future<void> callResult(arg) async {
    CallResult resp = CallResult.fromBuffer(arg);
    RTC().log("callResult======$resp ");
    if (resp.result == SignalResult.Accept) {
      //接听
      client = await Client.create();
      client?.onAddTrack = RTC().engine?.onAddTrack;
      client?.onSpeaker = RTC().engine?.onSpeaker;
      client?.onTrack = RTC().engine?.onTrack;
      client?.onRemoveTrack = RTC().engine?.onRemoveTrack;
      client?.join(resp.roomId, resp.callId, RTC().engine?.onConnect);
    } else if (resp.result == SignalResult.Reject) {
      //拒绝
    }
  }

  //被挂断
  Future<void> pushHangup(arg) async {
    PushHangup resp = PushHangup.fromBuffer(arg);
    RTC().log("PushHangup======$resp ");
    client?.close();
    RTC().engine?.onDisConnect?.call();
  }

  Future<void> call(String targetId) async {
    var req = CallReq.create();
    req.callId = userId;
    req.targetId = targetId;
    RTC().log("拨打：roomId:$req ");
    CallResp resp;
    WS().send(Module.IdSignal.value, Signal.IdCallReq.value, req, (data) {
      resp = CallResp.fromBuffer(data);
      RTC().log("拨打成功：roomId:${resp.roomId} ");
    }, onError: (code) {
      RTC().log("拨打失败");
    });
  }

  Future<void> accept(Session session) async {
    var req = AcceptReq.create();
    req.callId = session.callId;
    req.targetId = session.targetId;
    req.roomId = session.roomId;
    RTC().log("接听:$req ");
    AcceptResp resp;
    WS().send(Module.IdSignal.value, Signal.IdAcceptReq.value, req, (data) async {
      resp = AcceptResp.fromBuffer(data);
      client = await Client.create();
      client?.onAddTrack = RTC().engine?.onAddTrack;
      client?.onSpeaker = RTC().engine?.onSpeaker;
      client?.onTrack = RTC().engine?.onTrack;
      client?.onRemoveTrack = RTC().engine?.onRemoveTrack;
      client?.join(resp.roomId, session.targetId, RTC().engine?.onConnect);
      RTC().log("接听成功：roomId:${resp.roomId} ");
    }, onError: (code) {
      RTC().log("接听失败");
    });
  }

  Future<void> hangup(Session session) async {
    client?.close();
    RTC().engine?.onDisConnect?.call();
    var req = HangupReq.create();
    req.callId = session.callId;
    req.targetId = session.targetId;
    req.roomId = session.roomId;
    RTC().log("挂断:$req ");
    HangupResp resp;
    WS().send(Module.IdSignal.value, Signal.IdHangupReq.value, req, (data) async {
      resp = HangupResp.fromBuffer(data);
      RTC().log("挂断成功");
    }, onError: (code) {
      RTC().log("接听失败");
    });
  }
}