
import 'package:flutter_webrtc/flutter_webrtc.dart';

const RolePub = 0;
const RoleSub = 1;

const API_CHANNEL = 'ion-sfu';

const ERR_NO_SESSION = 'no active session, join first';

class JoinConfig {
  late bool noPublish;
  late bool noSubscribe;
  late bool noAutoSubscribe;
  JoinConfig(
      {this.noPublish = false,
        this.noSubscribe = false,
        this.noAutoSubscribe = false});

  Map toMap() {
    Map map = {};
    map["noPublish"] = noPublish;
    map["noSubscribe"] = noSubscribe;
    map["noAutoSubscribe"] = noAutoSubscribe;
    return map;
  }
}

class Subscription {
  String trackId;
  bool mute;
  bool subscribe;
  String layer;
  Subscription(
      {required this.trackId,
        required this.mute,
        required this.subscribe,
        required this.layer});
}


abstract class Sender {
  MediaStream get stream;

  /// [kind in 'video' | 'audio']
  RTCRtpTransceiver get transceivers;
}

class RTCConfiguration {
  /// 'vp8' | 'vp9' | 'h264'
  late String codec;
}

class Trickle {
  Trickle({required this.target, required this.candidate});
  factory Trickle.fromMap(Map<String, dynamic> map) => Trickle(
      candidate: RTCIceCandidate(
        map['candidate']['candidate'],
        map['candidate']['sdpMid'],
        map['candidate']['sdpMLineIndex'],
      ),
      target: map['target']);
  RTCIceCandidate candidate;
  int target;
  Map toMap() => {'target': target, 'candidate': candidate.toMap()};
}