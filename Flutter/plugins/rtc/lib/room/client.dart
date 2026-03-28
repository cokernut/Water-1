import 'dart:async';
import 'dart:convert';

import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:rtc/protocol/common.pbenum.dart';
import 'package:rtc/protocol/signal.pb.dart';
import 'package:rtc/room/transport.dart';
import 'package:rtc/rtc.dart';
import 'package:rtc/util/event_bus.dart';
import 'package:rtc/util/message_util.dart';
import 'package:rtc/ws/ws.dart';

import 'model.dart';
import 'stream.dart';
import 'utils.dart';


class Client {

  String roomId = "";

  Map<String, dynamic> config;
  Function(MediaStreamTrack track, RemoteStream stream)? onTrack;
  Function(MediaStreamTrack track, RemoteStream stream)? onAddTrack;
  Function(MediaStreamTrack track, RemoteStream stream)? onRemoveTrack;
  Function(RTCDataChannel channel)? onDataChannel;
  Function(Map<String, dynamic> speakers)? onSpeaker;

  static final defaultConfig = {
    'iceServers': [
      //{'urls': 'stun:stun.stunprotocol.org:3478'}
    ],
    'sdpSemantics': 'unified-plan'
  };

  bool initialized = false;
  Map<int, Transport> transports = {};

  Client(this.config);

  static Future<Client> create(
      {Map<String, dynamic>? config}) async {
    var client = Client(config ?? defaultConfig);

    client.transports = {
      RolePub: await Transport.create(
          role: RolePub,  config: config ?? defaultConfig),
      RoleSub: await Transport.create(
          role: RoleSub,  config: config ?? defaultConfig)
    };

    client.initialized = true;
    client.addListener();
    return client;
  }

  addListener() {
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdPushOffer.value), pushOffer);
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdTrickle.value), trickleMsg);
  }

  removeListener () {
    EventBus().removeListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdPushOffer.value), pushOffer);
    EventBus().removeListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdTrickle.value), trickleMsg);
  }

  Future<List<StatsReport>> getPubStats(MediaStreamTrack? selector) {
    return transports[RolePub]!.pc!.getStats(selector);
  }

  Future<List<StatsReport>> getSubStats(MediaStreamTrack? selector) {
    return transports[RoleSub]!.pc!.getStats(selector);
  }

  Future<void> publish(LocalStream stream) async {
    RTC().log('call====onConnect====publish');
    await stream.publish(transports[RolePub]!.pc!);
  }

  void close() {
    removeListener();
    transports.forEach((key, element) {
      element.pc!.close();
      element.pc!.dispose();
    });
  }

  Future<void> join(String roomId, String userId, Function()? onConnect) async {
      this.roomId = roomId;
      transports[RoleSub]!.pc!.onTrack = (RTCTrackEvent ev) {
        RTC().log("call======onTrack");
        var remote = makeRemote(ev.streams[0], transports[RoleSub]!);
        onTrack?.call(ev.track, remote);
      };
      transports[RoleSub]!.pc!.onAddTrack = (MediaStream stream, MediaStreamTrack track) {
        RTC().log("call======onAddTrack");
        var remote = makeRemote(stream, transports[RoleSub]!);
        onAddTrack?.call(track, remote);
      };
      transports[RoleSub]!.pc!.onRemoveTrack =
          (MediaStream stream, MediaStreamTrack track) {
            RTC().log("call======onRemoveTrack");
        var remote = makeRemote(stream, transports[RoleSub]!);
        onRemoveTrack?.call(track, remote);
      };
      transports[RoleSub]!.pc!.onDataChannel = (RTCDataChannel channel) {
        RTC().log("call======onDataChannel===${channel.label}");
        if (channel.label == API_CHANNEL) {
          transports[RoleSub]!.dc = channel;
          transports[RoleSub]!.onapiopen?.call();
          const json = JsonDecoder();
          channel.onMessage = (RTCDataChannelMessage msg) {
            onSpeaker?.call(json.convert(msg.text));
          };
        }
        onDataChannel?.call(channel);
      };

      var req = JoinReq.create();
      req.roomId = roomId;
      req.userId = userId;
      var pc = transports[RolePub]!.pc;
      if (pc != null) {
        var offer = await pc.createOffer({});
        pc.setLocalDescription(offer);
        req.offer = jsonEncode(offer.toMap());
      }
      req.joinConfig = jsonEncode(JoinConfig().toMap());
      RTC().log("call====加入：roomId:$req ");
      JoinResp resp;
      WS().send(Module.IdSignal.value, Signal.IdJoinReq.value, req, (data) {
        resp = JoinResp.fromBuffer(data);
        RTC().log("call===加入成功：$resp ");
        Map<String, dynamic> answerData = jsonDecode(resp.answer);
        var description = RTCSessionDescription(answerData["sdp"], answerData["type"]);
        var pc = transports[RolePub]!.pc;
        if (pc != null) {
          pc.setRemoteDescription(description);
          transports[RolePub]!.hasRemoteDescription = true;
          for (var c in transports[RolePub]!.candidates) {
            pc.addCandidate(c);
          }
          pc.onRenegotiationNeeded = onNegotiationNeeded;
        }
        onConnect?.call();
      }, onError: (code) {
        RTC().log("call===加入失败");
      });
  }

  //收到offer
  Future<void> pushOffer(arg) async {
    PushOffer offer = PushOffer.fromBuffer(arg);
    RTC().log("call===offer======$offer ");
    Map<String, dynamic> data = jsonDecode(offer.offer);
    var description = RTCSessionDescription(data["sdp"], data["type"]);
    var req = AnswerMsg.create();
    var pc = transports[RoleSub]!.pc;
    if (pc != null) {
      await pc.setRemoteDescription(description);
      for (var c in transports[RoleSub]!.candidates) {
        pc.addCandidate(c);
      }
      transports[RoleSub]!.candidates = [];
      var answer = await pc.createAnswer({});
      await pc.setLocalDescription(answer);
      req.answer = jsonEncode(answer.toMap());
    }
    WS().send(Module.IdSignal.value, Signal.IdAnswerMsg.value, req, (data) {}, hasResp: false);
  }

  Future<void> trickleMsg(arg) async {
    RTC().log("call===trickleMsg======1111");
    TrickleMsg msg = TrickleMsg.fromBuffer(arg);
    RTC().log("call===trickleMsg======$msg ");
    Map<String, dynamic> data = jsonDecode(msg.trickle);
    var trickle = Trickle.fromMap(data);
    var pc = transports[trickle.target]!.pc;
    if (pc != null && transports[trickle.target]!.hasRemoteDescription) {
      RTC().log("call===trickleMsg======1111 ");
      await pc.addCandidate(trickle.candidate);
    } else {
      RTC().log("call===trickleMsg======222 ");
      transports[trickle.target]!.candidates.add(trickle.candidate);
    }
  }

  //重协商，发送offer
  Future<void> onNegotiationNeeded() async {
    try {
      var pc = transports[RolePub]!.pc;
      if (pc != null) {
        var offer = await pc.createOffer({});
        setPreferredCodec(offer);
        await pc.setLocalDescription(offer);
        var req = OfferReq.create();
        req.offer = jsonEncode(offer.toMap());
        OfferResp resp;
        WS().send(Module.IdSignal.value, Signal.IdOfferReq.value, req, (data) {
          resp = OfferResp.fromBuffer(data);
          Map<String, dynamic> answerData = jsonDecode(resp.answer);
          var description = RTCSessionDescription(answerData["sdp"], answerData["type"]);
          var pc = transports[RolePub]!.pc;
          if (pc != null) {
            pc.setRemoteDescription(description);
          }
          RTC().log("call===offer=====11=$resp ");
        }, onError: (code) {
          RTC().log("call===offer==11=失败");
        });
      }
    } catch (err, st) {
      RTC().log('call===onnegotiationneeded: e => ${err.toString()} $st');
    }
  }

  void setPreferredCodec(RTCSessionDescription description) {
    var capSel = CodecCapabilitySelector(description.sdp!);
    var acaps = capSel.getCapabilities('audio');
    if (acaps != null) {
      acaps.codecs = acaps.codecs
          .where((e) => (e['codec'] as String).toLowerCase() == 'opus')
          .toList();
      acaps.setCodecPreferences('audio', acaps.codecs);
      capSel.setCapabilities(acaps);
    }

    var vcaps = capSel.getCapabilities('video');
    if (vcaps != null) {
      vcaps.codecs = vcaps.codecs
          .where((e) => (e['codec'] as String).toLowerCase() == 'vp8')
          .toList();
      vcaps.setCodecPreferences('video', vcaps.codecs);
      capSel.setCapabilities(vcaps);
    }
    description.sdp = capSel.sdp();
  }

  Future<RTCDataChannel> createDataChannel(String label) {
    if (transports.isEmpty) {
      throw AssertionError(ERR_NO_SESSION);
    }
    return transports[RolePub]!.pc!.createDataChannel(label, RTCDataChannelInit()..maxRetransmits = 30);
  }
}
