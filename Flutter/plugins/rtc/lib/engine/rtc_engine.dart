import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:rtc/config/api.dart';
import 'package:rtc/controller/rtc_controller.dart';
import 'package:rtc/room/client.dart';
import 'package:rtc/room/stream.dart';
import 'package:rtc/ws/ws.dart';

import '../model/session.dart';


typedef OnReceiveCall = Function(Session session);
typedef OnConnect = Function();
typedef OnDisConnect = Function();
typedef OnTrack = Function(MediaStreamTrack track, RemoteStream stream);
typedef OnAddTrack = Function(MediaStreamTrack track, RemoteStream stream);
typedef OnRemoveTrack = Function(MediaStreamTrack track, RemoteStream stream);
typedef OnSpeaker = Function(Map<String, dynamic> speakers);

class RTCEngine {

  //被呼叫，响铃
  OnReceiveCall? onReceiveCall;
  //加入房间回调
  OnConnect? onConnect;
  //挂断回调
  OnDisConnect? onDisConnect;

  OnTrack? onTrack;

  OnAddTrack? onAddTrack;

  OnSpeaker? onSpeaker;

  OnRemoveTrack? onRemoveTrack;

  Client? get client => RTCController().client;

  void connect(String token, [PlatformType platformType = PlatformType.pro]) {
    RTCController().addListener();
    WS().connect(Api().rtcHost(platformType) + token);
  }

  void disconnect() {
    RTCController().removeListener();
    WS().disconnect();
  }

  void call(String targetId) {
    RTCController().call(targetId);
  }

  void accept(Session session) {
    RTCController().accept(session);
  }

  void hangup(Session session) {
    RTCController().hangup(session);
  }
}