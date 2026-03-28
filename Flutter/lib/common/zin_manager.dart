import 'package:get/get.dart';
import 'package:im/engine/im_engine.dart';
import 'package:im/im.dart';
import 'package:im/model/im_message.dart';
import 'package:rtc/engine/rtc_engine.dart';
import 'package:rtc/model/session.dart';
import 'package:rtc/rtc.dart';
import '../common/enum.dart';
import '../util/log_util.dart';

import '../config/key.dart';
import '../routes/app_pages.dart';
import '../util/event_bus.dart';

class ZinManager {
  static final ZinManager _instance = ZinManager._internal();
  factory ZinManager() => _instance;
  ZinManager._internal();

  late IMEngine imEngine;
  late RTCEngine rtcEngine;

  Session? session;

  void init(String token) {
    IM().init();
    IM().log = (String log){
      LogUtil.d(log);
    };
    RTC().init();
    RTC().log = (String log){
      LogUtil.d(log);
    };

    imEngine = IM().createEngine();
    imEngine.connect(token);

    rtcEngine = RTC().createEngine();
    rtcEngine.connect(token);

    imEngine.onMessageReceived = (IMMessage message){
      LogUtil.d("=====收到消息：${message.toJson()}");
      EventBus().commit(WKey.eventMessageReceived, message);
    };

    rtcEngine.onReceiveCall = (Session session) {
      LogUtil.d("====onReceiveCall=====${session.callId}===${session.roomId}");
      this.session = session;
      Get.toNamed(AppRoutes.call, arguments: {
        "callId": session.callId,
        "targetId": session.targetId,
        "roomId": session.roomId,
        "callType": CallType.call
      });
    };
  }

  void call(String targetId) {
    Get.toNamed(AppRoutes.call, arguments: {
      "targetId": targetId,
      "callType": CallType.call
    });
  }
}