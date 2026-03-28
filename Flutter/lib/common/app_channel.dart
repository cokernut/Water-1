import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';

import 'method_config.dart';

class AppChannel {
  static final AppChannel _instance = AppChannel._internal();
  factory AppChannel() => _instance;
  AppChannel._internal() {
    init();
  }

  late MethodChannel _channel;

  init() {
    _channel = const MethodChannel('top.whisper.water');
    _channel.setMethodCallHandler(_handler);
  }


  ///
  /// 获取PlatformType
  Future<String> getPlatformType() async {
    return await _channel.invokeMethod(MethodConfig.native_method_getPlatformType);
  }

  ///
  /// 获取ChannelId
  Future<String> getChannelId() async {
    return await _channel.invokeMethod(MethodConfig.native_method_getChannelId);
  }

  ///
  /// 获取VersionCode
  Future<int> getVersionCode() async {
    return await _channel.invokeMethod(MethodConfig.native_method_getVersionCode);
  }

  ///
  /// 获取VersionName
  Future<String> getVersionName() async {
    return await _channel.invokeMethod(MethodConfig.native_method_getVersionName);
  }

  ///
  /// 获取PackageName
  Future<String> getPackageName() async {
    return await _channel.invokeMethod(MethodConfig.native_method_getPackageName);
  }

  ///
  /// 获取AndroidId
  Future<String> getAndroidId() async {
    return await _channel.invokeMethod(MethodConfig.native_method_getAndroidId);
  }

  Function? OAIDResult;

  ///
  /// 获取OAID
  Future<void> getOAID(Function result) async {
    OAIDResult = result;
    return await _channel.invokeMethod(MethodConfig.native_method_getOAID);
  }

  ///
  /// 安装apk
  Future<void> installApk(String path) async {
    return await _channel.invokeMethod(MethodConfig.native_method_installApk, {MethodConfig.argument_apk_path : path});
  }

  ///
  /// 显示桌面角标
  /// [count] count为0的时候表示清除角标
  void showBadge(String title, String text, int id, int count) async {
    // void showBadge(int count) async {
    if (Platform.isAndroid) {
      return await _channel.invokeMethod(MethodConfig.native_method_showBadge,
          // {MethodConfig.argument_badge_count : count});
          {MethodConfig.argument_badge_title: title, MethodConfig.argument_badge_text: text, MethodConfig.argument_badge_id: id, MethodConfig.argument_badge_count: count});
    }
  }

  ///
  /// 显示通知
  /// [count] 为0的时候表示清除角标
  void setNotification(String title, String text, int id, int count) async {
    if (Platform.isAndroid) {
      return await _channel.invokeMethod(MethodConfig.native_method_setNotification,
          {MethodConfig.argument_notification_title: title, MethodConfig.argument_notification_text: text, MethodConfig.argument_notification_id: id, MethodConfig.argument_notification_count: count});
    }
  }

  ///
  /// 启动Activity
  void startActivity() async {
    if (Platform.isAndroid) {
      return await _channel.invokeMethod(MethodConfig.native_method_startActivity);
    }
  }

  ///
  /// 设置是否锁屏  true 会锁屏   false 不会锁屏
  void setLockPatternEnabled(bool enabled) async {
    if (Platform.isAndroid) {
      return await _channel.invokeMethod(MethodConfig.native_method_setLockPatternEnabled, {"enabled": enabled});
    }
  }

  ///
  /// 获取设备性能等级， -1：未定义的设备  0：低端机  1：中端机  2：高端机
  Future<int> getDeviceLevel() async {
    return await _channel.invokeMethod(MethodConfig.native_method_getDeviceLevel);
  }


  ///
  /// 根据路径获取文件MD5
  Future<String> getFileMD5(String path) async {
    if (Platform.isAndroid) {
      return await _channel.invokeMethod(MethodConfig.native_method_getFileMD5, {"path": path});
    } else {
      return "";
    }
  }

  Function? locationResult;
  ///
  /// 获取位置  广东省-广州市-白云区 当结果为""(空字符串)的时候定位失败
  Future<void> getLocation(Function result) async {
    locationResult = result;
    return await _channel.invokeMethod(MethodConfig.native_method_getLocation);
  }

  Future<dynamic> _handler(MethodCall call) async {
    switch (call.method) {
      case MethodConfig.flutter_method_OAIDResult:
        String oaid = call.arguments[MethodConfig.argument_OAIDResult];
        if(OAIDResult != null) {
          OAIDResult!(oaid);
        }
        break;
      case MethodConfig.flutter_method_locationResult:
        if (locationResult != null) {
          if (call.arguments[MethodConfig.argument_locationResult] == "--") {
            locationResult!("");
          } else {
            locationResult!(call.arguments[MethodConfig.argument_locationResult]);
          }
        }
        break;
    }
  }


}