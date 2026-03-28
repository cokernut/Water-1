import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:get/get.dart';
import 'package:rtc/engine/rtc_engine.dart';
import '../../common/base_controller.dart';

class MessageListController extends BaseController {

  late RTCEngine rtcEngine;
  String roomId = "";
  String callId = '';
  var changeView = false.obs;

  final localRenderer = RTCVideoRenderer();
  final remoteRenderer = RTCVideoRenderer();

  @override
  void onInit() {
    super.onInit();
    //保存token
  }

  @override
  void onReady() {
    super.onReady();

  }

  @override
  void onClose() {
    super.onClose();
  }

}
