import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:rtc/engine/rtc_engine.dart';
import 'package:rtc/room/stream.dart';
import 'package:rtc/rtc.dart';

class PubSub extends StatefulWidget {
  @override
  _PubSubState createState() => _PubSubState();
}

class _PubSubState extends State<PubSub> {
  final _localRenderer = RTCVideoRenderer();
  final List<RTCVideoRenderer> _remoteRenderers = <RTCVideoRenderer>[];
  final _room = 'ion';
  final _uid = DateTime.now().millisecondsSinceEpoch;
  late RTCEngine rtcEngine;
  String roomId = "";
  bool changeView = false;
  var localRenderer = RTCVideoRenderer();
  var remoteRenderer = RTCVideoRenderer();

  @override
  void initState() {
    super.initState();
    connect();
  }

  void connect() async {
    rtcEngine = RTC().createEngine();
    rtcEngine.connect("token");
    // rtcEngine.onReceiveCall = (Int64 callId, String roomId) {
    //   print("====onReceiveCall=====$callId===$roomId");
    //   this.roomId = roomId;
    // };

    rtcEngine.onSpeaker = (Map<String, dynamic> list) {
      print('call====onspeaker: $list');
    };

    rtcEngine.onTrack = (track, RemoteStream remoteStream) async {
      print('call===onTrack: remote stream => ${remoteStream.id}');
      if (track.kind == 'video') {
        await remoteRenderer.initialize();
        remoteRenderer.srcObject = remoteStream.stream;
        setState(() {});
      }
    };

    rtcEngine.onRemoveTrack = (track, RemoteStream remoteStream) {
      print('call===ontrackevent state = remove track');
    };

    rtcEngine.onConnect = () async {
      print('call====onConnect====');
      await localRenderer.initialize();
      var localStream = await LocalStream.getUserMedia(constraints: Constraints.defaults);
      print('call====onConnect====1111');
      await rtcEngine.client?.publish(localStream);
      localRenderer.srcObject = localStream.stream;
      setState(() {});
    };
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'ion-sfu',
        home: Scaffold(
            appBar: AppBar(
              title: Text('ion-sfu'),
            ),
            body: OrientationBuilder(builder: (context, orientation) {
              return Column(
                children: [
                  Row(
                    children: [Text('Local Video')],
                  ),
                  Row(
                    children: [
                      SizedBox(
                          width: 160,
                          height: 120,
                          child: RTCVideoView(_localRenderer, mirror: true))
                    ],
                  ),
                  Row(
                    children: [Text('Remote Video')],
                  ),
                  Row(
                    children: [
                      ..._remoteRenderers.map((remoteRenderer) {
                        return SizedBox(
                            width: 160,
                            height: 120,
                            child: RTCVideoView(remoteRenderer));
                      }).toList(),
                    ],
                  ),
                ],
              );
            })));
  }
}
