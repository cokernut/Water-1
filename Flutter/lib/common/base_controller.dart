import 'package:get/get.dart';

import '../util/log_util.dart';

class BaseController extends FullLifeCycleController with FullLifeCycleMixin {

  @override
  void onInit() {
    super.onInit();
    LogUtil.d("App===========onInit===${toString()}===$hashCode");
  }

  @override
  void onReady() {
    super.onReady();
    LogUtil.d("App===========onReady===${toString()}===$hashCode");
  }

  @override
  void onClose() {
    super.onClose();
    LogUtil.d("App===========onClose===${toString()}===$hashCode");
  }

  @override
  Future<bool> didPushRoute(String route) {
    LogUtil.d("App===========didPushRoute===$route===${toString()}");
    return super.didPushRoute(route);
  }

  @override
  Future<bool> didPopRoute() {
    LogUtil.d("App===========didPopRoute===${toString()}");
    return super.didPopRoute();
  }

  /// 申请将暂时暂停
  @override
  void onDetached() {
    LogUtil.d("App===========onDetached===${toString()}");
  }

  /// 处于这种状态的应用程序应该假设它们可能在任何时候暂停
  @override
  void onInactive() {
    LogUtil.d("App===========onInactive===${toString()}");
  }

  /// 应用程序不可见，后台
  @override
  void onPaused() {
    LogUtil.d("App===========onPaused===${toString()}");
  }

  /// 应用程序可见，前台
  @override
  void onResumed() {
    LogUtil.d("App===========onResumed===${toString()}");
  }
}