import 'package:flutter/material.dart';

import '../util/log_util.dart';

abstract class BaseState<T extends StatefulWidget> extends State<T> with RouteAware, WidgetsBindingObserver {

  @override
  void didChangeDependencies() {
    //MyApp.routeObserver.subscribe(this, ModalRoute.of(context) as PageRoute);
    super.didChangeDependencies();
  }

  ///
  /// A -> B(自身) -> C
  /// 在C页面关闭后，B页面调起该方法
  ///
  @override
  void didPopNext() {}

  ///
  /// A -> B(自身) -> C
  /// 当由A打开B页面时，B页面调起该方法
  ///
  @override
  void didPush() {}

  ///
  /// A -> B(自身) -> C
  /// 当B页面关闭时，B页面调起该方法
  ///
  @override
  void didPop() {}

  ///
  /// A -> B(自身) -> C
  /// 当从B页面打开C页面时，该方法被调起
  ///
  @override
  void didPushNext() {}

  ///生命周期变化时回调
  // resumed:应用可见并可响应用户操作
  // inactive:用户可见，但不可响应用户操作
  // paused:已经暂停了，用户不可见、不可操作
  // suspending：应用被挂起，此状态IOS永远不会回调
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.inactive: // 处于这种状态的应用程序应该假设它们可能在任何时候暂停。
        appInactive();
        LogUtil.d("App======可能在任何时候暂停");
        break;
      case AppLifecycleState.resumed: // 应用程序可见，前台
        appResumed();
        LogUtil.d("App======前台");
        break;
      case AppLifecycleState.paused: // 应用程序不可见，后台
        appPaused();
        LogUtil.d("App======后台");
        break;
      case AppLifecycleState.detached: // 申请将暂时暂停
        appDetached();
        LogUtil.d("App======申请将暂时暂停");
        break;
    }
  }

  /// 处于这种状态的应用程序应该假设它们可能在任何时候暂停。
  void appInactive() {}

  /// 应用程序可见，前台
  void appResumed() {}

  /// 应用程序不可见，后台
  void appPaused() {}

  /// 申请将暂时暂停
  void appDetached() {}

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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // LogUtil.d("page=====init====${toStringShort()}=====${toStringShort().split("#")[0]}");
  }

  @override
  void dispose() {
    // LogUtil.d("page=====dispose====${toStringShort()}=====${toStringShort().split("#")[0]}");
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}