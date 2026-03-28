import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../util/log_util.dart';

class AppMiddleware extends GetMiddleware {

  /// 当被调用路由的页面被搜索时，这个函数将被调用。它将RouteSettings作为重定向的结果。或者给它null，就没有重定向了。
  @override
  RouteSettings? redirect(String? route) {
    LogUtil.d("Middleware========redirect===$route");
    return null;
  }

  /// 在调用页面时，创建任何东西之前，这个函数会先被调用。 您可以使用它来更改页面的某些内容或给它一个新页面。
  @override
  GetPage? onPageCalled(GetPage? page) {
    LogUtil.d("Middleware========onPageCalled===self====${Get.currentRoute}");
    return page;
  }


  /// 这个函数将在绑定初始化之前被调用。 在这里，您可以更改此页面的绑定。
  @override
  List<Bindings>? onBindingsStart(List<Bindings>? bindings) {
    LogUtil.d("Middleware========onBindingsStart===${bindings.toString()}");
    return bindings;
  }

  /// 这个函数将在绑定初始化之后被调用。 在这里，您可以在创建绑定之后和创建页面widget之前执行一些操作。
  @override
  GetPageBuilder? onPageBuildStart(GetPageBuilder? page) {
    LogUtil.d("Middleware========onPageBuildStart===$page");
    return page;
  }

  /// 这个函数将在GetPage.page调用后被调用，并给出函数的结果，并获取将要显示的widget。
  @override
  Widget onPageBuilt(Widget page) {
    LogUtil.d("Middleware========onPageBuilt===$page");
    return page;
  }

  /// 这个函数将在处理完页面的所有相关对象(Controllers, views, ...)之后被调用。
  @override
  void onPageDispose() {
    LogUtil.d("Middleware========onPageDispose===${Get.currentRoute}");
  }

  @override
  Future<GetNavConfig?> redirectDelegate(GetNavConfig route) {
    LogUtil.d("Middleware========redirectDelegate===$route");
    return SynchronousFuture(route);
  }
}