import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:rtc/engine/rtc_engine.dart';
import 'package:rtc/room/client.dart';
import 'package:rtc/room/stream.dart';
import 'package:rtc/rtc.dart';

class EchoTest extends StatefulWidget {
  @override
  _EchoTestState createState() => _EchoTestState();
}

class _EchoTestState extends State<EchoTest> {
  var localRenderer = RTCVideoRenderer();
  var remoteRenderer = RTCVideoRenderer();
  final _room = 'ion';
  RemoteStream? _remoteStream;

  final _uid = DateTime.now().millisecondsSinceEpoch;
  int subBitrate = 0;
  late int layerIndex;
  var bytesPrev;
  var timestampPrev;
  late RTCEngine rtcEngine;
  String roomId = "";
  bool changeView = false;


  @override
  void initState() {
    super.initState();
    layerIndex = 1;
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


  void rtcConnect() {
    rtcEngine.connect("token");
  }

  void rtcDisconnect() {
    rtcEngine.disconnect();
  }

  void call() {
    // rtcEngine.call(".userId", Int64(7046605705595326464));
  }

  void accept() {
    // rtcEngine.accept(callId, Get.find<UserService>().user.value.userId, roomId);
  }

  void _selectSimulcastLayer(int? idx) {
    switch (idx) {
      case 1:
        _remoteStream?.preferLayer!(Layer.high);
        break;
      case 2:
        _remoteStream?.preferLayer!(Layer.medium);
        break;
      case 3:
        _remoteStream?.preferLayer!(Layer.low);
        break;
    }
    setState(() {
      layerIndex = idx!;
    });
  }

  @override
  Widget build(context) => MaterialApp(
      title: 'ion-sfu',
      home: Scaffold(
          appBar: AppBar(title: Text('Echo Test')),
          body: Center(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                  'Local ${localRenderer.videoWidth}x${localRenderer.videoHeight}'),
              Expanded(child: RTCVideoView(localRenderer)),
              SizedBox(
                height: 10,
              ),
              Text('Select Layer:', textAlign: TextAlign.center),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text('high:'),
                  Radio(
                    value: 1,
                    groupValue: layerIndex,
                    onChanged: _selectSimulcastLayer,
                  ),
                  SizedBox(width: 20),
                  Text('medium:'),
                  Radio(
                    value: 2,
                    groupValue: layerIndex,
                    onChanged: _selectSimulcastLayer,
                  ),
                  Text('low:'),
                  Radio(
                    value: 3,
                    groupValue: layerIndex,
                    onChanged: _selectSimulcastLayer,
                  )
                ],
              ),
              Text(
                  'Remote   ${remoteRenderer.videoWidth}x${remoteRenderer.videoHeight}   $subBitrate kbps'),
              Expanded(child: RTCVideoView(remoteRenderer)),
              SizedBox(
                height: 10,
              ),
            ],
          )),
          floatingActionButton: FloatingActionButton(
              onPressed: call, child: Icon(Icons.phone))));
}
