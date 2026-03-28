import 'dart:async';
import 'dart:io';

import 'package:get/get.dart';
import '../common/app_channel.dart';
import '../config/key.dart';
import '../routes/app_pages.dart';
import '../service/user_service.dart';
import '../util/device_util.dart';
import '../util/local_storage.dart';
import '../util/log_util.dart';
import '../util/throttle_util.dart';


import '../net/ws.dart';
import 'enum.dart';

class AppData {
  static final AppData _instance = AppData._internal();
  factory AppData() => _instance;
  AppData._internal() {
    init();
  }

  //防止重复点击
  late ThrottleUtil interval;

  init() {
    interval = ThrottleUtil();
  }

  //包的环境
  PlatformType platformType = PlatformType.pro;

  String location=""; //定位数据
  String localUserToken=""; //本地token

  String androidId = "";

  String openInstallCode = "";
  String versionName = "";
  int androidSDKVersion = 30;
  int versionCode = 0;
  // channelId
  String channelId = "100000";

  initData() async {
    if (Platform.isAndroid) {
      var type = await AppChannel().getPlatformType();
      if (type == "pro") {
        platformType = PlatformType.pro;
      } else if (type == "uat") {
        platformType = PlatformType.uat;
      } else if (type == "sit") {
        platformType = PlatformType.sit;
      } else if (type == "dev") {
        platformType = PlatformType.dev;
      } else {
        platformType = PlatformType.dev;
      }
    }
    channelId = await AppChannel().getChannelId();
    versionCode = await AppChannel().getVersionCode();
    versionName = await AppChannel().getVersionName();
    print("====PlatformType: $platformType====");
  }

  void clearUserData() {
    Get.find<UserService>().initData();
    localUserToken = "";
    LocalStorage().removeGlobalData(WKey.localUserToken);
  }

  void exitLogin({isClose=true}) {
    LogUtil.d("app=======exitLogin");
    clearUserData();
    if (isClose) {
      WS().disconnect();
    }
  }

  void goLoginPage() {
    Get.offNamedUntil(AppRoutes.login, (route) => false);
  }

  Future<void> loadDeviceInfo({isPush = false}) async {
    DeviceUtils();
    if (Platform.isAndroid) {
      androidId = await AppChannel().getAndroidId();
      androidSDKVersion = DeviceUtils().deviceInfo["version"]["sdkInt"];
      LogUtil.d("Device=====version==sdkInt:$androidSDKVersion===");
      LogUtil.d("Device=====androidId:$androidId=====versionCode:$versionCode===");
    } else {
    }
  }

}
