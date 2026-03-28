import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:get/get.dart';
import 'package:rtc/model/session.dart';
import 'package:rtc/room/stream.dart';
import '../../common/base_controller.dart';
import '../../common/zin_manager.dart';
import '../../util/log_util.dart';

import '../../common/enum.dart';
import '../../util/permission_util.dart';
import '../../widget/toast.dart';

class CallController extends BaseController {

  String? callId;
  String? roomId;
  String? targetId;
  late CallType callType;

  var changeView = false.obs;

  Map? arguments;

  final localRenderer = RTCVideoRenderer();
  final remoteRenderer = RTCVideoRenderer();

  @override
  void onInit() {
    super.onInit();
    arguments = Get.arguments;
    if (arguments != null) {
       if (arguments!.containsKey("targetId")) {
        targetId = arguments!["targetId"];
       }
       if (arguments!.containsKey("callType")) {
         callType = arguments!["callType"];
       }
       if (arguments!.containsKey("callId")) {
         callId = arguments!["callId"];
       }
       if (arguments!.containsKey("roomId")) {
         roomId = arguments!["roomId"];
       }
    }
    initEngine();
  }

  @override
  void onReady() {
    super.onReady();
    if (callType == CallType.call) {
      call();
    }
  }

  void initEngine(){
    ZinManager().rtcEngine.onSpeaker = (Map<String, dynamic> list) {
      LogUtil.d('call====onspeaker: $list');
    };

    ZinManager().rtcEngine.onTrack = (track, RemoteStream remoteStream) async {
      LogUtil.d('call===onTrack: remote stream => ${remoteStream.id}');
      if (track.kind == 'video') {
        await remoteRenderer.initialize();
        remoteRenderer.srcObject = remoteStream.stream;
        changeView.value = !changeView.value;
      }
    };

    ZinManager().rtcEngine.onRemoveTrack = (track, RemoteStream remoteStream) {
      LogUtil.d('call===ontrackevent state = remove track');
    };

    ZinManager().rtcEngine.onConnect = () async {
      LogUtil.d('call====onConnect====');
      await localRenderer.initialize();
      var localStream = await LocalStream.getUserMedia(constraints: Constraints.defaults);
      LogUtil.d('call====onConnect====1111');
      await ZinManager().rtcEngine.client?.publish(localStream);
      localRenderer.srcObject = localStream.stream;
      changeView.value = !changeView.value;
    };

    ZinManager().rtcEngine.onDisConnect = () async {
      LogUtil.d('call====onDisConnect====');
      Get.back();
    };
  }

  @override
  void onClose() {
    super.onClose();
  }

  void call() {
    PermissionUtil.requestCameraAndMicroPermissions(back: (result) {
      if (result) {
        if (targetId != null) {
          ZinManager().rtcEngine.call(targetId!);
        } else {
          Get.back();
        }
      } else {
        Toast.showToast("请在软件设置中授予相机、录音和附近设备权限");
        Get.back();
      }
    });

  }

  void accept() {
    LogUtil.d("accept======receiveRequestPerm");

    PermissionUtil.requestCameraAndMicroPermissions(back: (result) {
      if (result) {
        var session = Session(callId!, targetId!, roomId!);
        ZinManager().rtcEngine.accept(session);
      } else  {
          Toast.showToast("请在软件设置中授予相机、录音和附近设备权限");
      }
    });
  }

  void hangup() {
    LogUtil.d("call======hangup");
    var session = Session(callId!, targetId!, roomId!);
    ZinManager().rtcEngine.hangup(session);
  }
}
