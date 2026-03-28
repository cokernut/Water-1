import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../config/key.dart';
import '../util/event_bus.dart';
import '../util/log_util.dart';

class AppLifecycleService extends GetxService with WidgetsBindingObserver {

  Future<AppLifecycleService> init() async {
    return this;
  }

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  ///生命周期变化时回调
  // resumed:应用可见并可响应用户操作
  // inactive:用户可见，但不可响应用户操作
  // paused:已经暂停了，用户不可见、不可操作
  // suspending：应用被挂起，此状态IOS永远不会回调
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    EventBus().commit(WKey.eventLifecycleState, state);
    switch (state) {
      case AppLifecycleState.inactive: // 处于这种状态的应用程序应该假设它们可能在任何时候暂停。
        LogUtil.d("App======可能在任何时候暂停");
        break;
      case AppLifecycleState.resumed: // 应用程序可见，前台
        LogUtil.d("App======前台");
        break;
      case AppLifecycleState.paused: // 应用程序不可见，后台
        LogUtil.d("App======后台");
        break;
      case AppLifecycleState.detached: // 申请将暂时暂停
        LogUtil.d("App======申请将暂时暂停");
        break;
    }
  }

  ///当前系统改变了一些访问性活动的回调
  @override
  void didChangeAccessibilityFeatures() {
    super.didChangeAccessibilityFeatures();
  }

  ///低内存回调
  @override
  void didHaveMemoryPressure() {
    super.didHaveMemoryPressure();
  }

  ///用户本地设置变化时调用，如系统语言改变
  @override
  void didChangeLocales(List<Locale>? locale) {
    super.didChangeLocales(locale);
  }

  ///应用尺寸改变时回调，例如旋转
  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
  }

  /// {@macro on_platform_brightness_change}
  @override
  void didChangePlatformBrightness() {
    super.didChangePlatformBrightness();
  }

  ///文字系数变化
  @override
  void didChangeTextScaleFactor() {
    super.didChangeTextScaleFactor();
  }
}
