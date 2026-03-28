import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:get/get.dart';

import 'call_controller.dart';

class CallPage extends GetView<CallController> {
  const CallPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(child: SizedBox(
      height: 600,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          InkWell(
            onTap: controller.accept,
            child: Text("Accept"),
          ),
          SizedBox(height: 20),
          InkWell(
            onTap: controller.hangup,
            child: Text("Hangup"),
          ),
          SizedBox(height: 20),
          Obx(() => controller.changeView.value ? SizedBox(
              width: 160,
              height: 120,
              child: RTCVideoView(controller.localRenderer, mirror: true)):SizedBox(
              width: 160,
              height: 120,
              child: RTCVideoView(controller.localRenderer, mirror: true))),
          Obx(() => controller.changeView.value ? SizedBox(
              width: 160,
              height: 120,
              child: RTCVideoView(controller.remoteRenderer, mirror: true)):SizedBox(
              width: 160,
              height: 120,
              child: RTCVideoView(controller.remoteRenderer, mirror: true))),
        ],
      ),
    ));
  }
}