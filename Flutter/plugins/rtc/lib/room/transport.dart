import 'dart:convert';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:rtc/protocol/common.pbenum.dart';
import 'package:rtc/protocol/signal.pb.dart';
import 'package:rtc/rtc.dart';
import 'package:rtc/ws/ws.dart';

import 'model.dart';

class Transport {

  bool hasRemoteDescription = false;
  Function()? onapiopen;
  RTCDataChannel? dc;
  RTCPeerConnection? pc;
  List<RTCIceCandidate> candidates = [];

  Transport();

  static Future<Transport> create(
      {required int role,
        required Map<String, dynamic> config}) async {
    var transport = Transport();
    var pc = await createPeerConnection(config);

    transport.pc = pc;

    if (role == RolePub) {
      transport.dc = await pc.createDataChannel(
          API_CHANNEL, RTCDataChannelInit()..maxRetransmits = 30);
    }

    pc.onIceCandidate = (candidate) {
      RTC().log("call=====onIceCandidate====$candidate==$role");
      var req = TrickleMsg.create();
      req.trickle = jsonEncode(Trickle(target: role, candidate: candidate).toMap());
      WS().send(Module.IdSignal.value, Signal.IdTrickle.value, req, (data) {}, hasResp: false);
    };

    pc.onIceConnectionState = (state) => {
      RTC().log("call=====onIceConnectionState====$state"),
      if (pc.iceConnectionState == RTCIceConnectionState.RTCIceConnectionStateDisconnected){
        RTC().log("call=====onIceConnectionState====22."),
        pc.restartIce(),
      }
    };

    return transport;
  }
}