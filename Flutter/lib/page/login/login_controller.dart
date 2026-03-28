import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/app_data.dart';
import '../../common/base_controller.dart';
import '../../config/api.dart';
import '../../net/http.dart';
import '../../routes/app_pages.dart';
import '../../service/user_service.dart';
import '../../util/log_util.dart';
import '../../widget/toast.dart';

class LoginController extends BaseController {
  final formKey = GlobalKey<FormState>();
  String username = "";
  String password = "";

  Map? arguments;

  @override
  void onInit() {
    arguments = Get.arguments;
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void login() {
    AppData().interval.throttle(() {
      if (formKey.currentState!.validate()) {
        //注册
        var params = <String, String>{};
        params['username'] = username;
        params['password'] = password;
        Http.post<Map>(Api.login, params, (data) => {
          LogUtil.d("login===data===$data"),
          //请求回来
          Get.find<UserService>().user.value.token = data["token"],
          Get.find<UserService>().user.value.userId = data["userId"],
          Get.find<UserService>().user.value.userName = data["username"],
          Get.find<UserService>().user.value.imToken = data["imToken"],
          Get.find<UserService>().user.value.imUserId = data["imUserId"],
          //请求回来
          Get.offNamedUntil(AppRoutes.main, (route) => false),
        },onError: (code, msg) => {
          Toast.showToast(msg),
        });
      }
    }, milliseconds: 1500);
  }

  void goRegister() {
    Get.toNamed(AppRoutes.register);
  }
}
