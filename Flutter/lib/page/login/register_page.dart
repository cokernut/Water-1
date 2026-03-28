import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../page/login/register_controller.dart';
import '../../widget/custom_appbar.dart';

class RegisterPage extends GetView<RegisterController> {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar.appBar('注册'),
      body: Container(
        alignment: Alignment.center,
        color: Colors.white,
        child: SizedBox(
          width: 240,
          height: 440,
          child: Form(
            key: controller.formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextFormField(
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    hintText: '请输入用户名',
                  ),
                  validator: (value) {
                    if (value != null && value.isEmpty) {
                      return '请输入用户名';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    controller.username = value;
                  },
                ),
                TextFormField(
                  obscureText: true,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    hintText: '请输入密码',
                  ),
                  validator: (value) {
                    if (value != null && value.isEmpty) {
                      return '请输入密码';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    controller.password = value;
                  },
                ),
                TextFormField(
                  obscureText: true,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    hintText: '请再次输入密码',
                  ),
                  validator: (value) {
                    if (value != null && value.isEmpty) {
                      return '请再次输入密码';
                    }
                    if (controller.password != controller.confirmPassword) {
                      return "两次输入的密码不一致";
                    }
                    return null;
                  },
                  onChanged: (value) {
                    controller.confirmPassword = value;
                  },
                ),
                TextButton(
                  onPressed: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                    controller.register();
                  },
                  child: Text("注册", style: TextStyle(fontSize: 16, color: Colors.blue)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
