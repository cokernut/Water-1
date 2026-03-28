import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/app_data.dart';
import '../../common/base_controller.dart';
import '../../config/api.dart';
import '../../net/http.dart';
import '../../util/log_util.dart';
import '../../widget/toast.dart';

class RegisterController extends BaseController {
  final formKey = GlobalKey<FormState>();
  String username = "";
  String password = "";
  String confirmPassword = "";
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

  void register() {
    AppData().interval.throttle(() {
      if (formKey.currentState!.validate()) {
        //注册
        var params = <String, String>{};
        params['username'] = username;
        params['password'] = password;
        params['rePassword'] = confirmPassword;
        Http.post(Api.register, params, (data) => {
          LogUtil.d("register===data===$data"),
            //请求回来
          Toast.showToast("注册成功"),
          Get.back(),
        }, onError: (code, msg) => {
          Toast.showToast(msg),
        });
      }
    }, milliseconds: 1500);
  }
}
