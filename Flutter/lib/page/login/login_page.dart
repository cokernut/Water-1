import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../page/login/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      color: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(10),
        width: 240,
        height: 305,
        child: Form(
          key: controller.formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("登录", style: TextStyle(fontSize: 32, color: Colors.lightGreen)),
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
              TextButton(
                onPressed: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  controller.login();
                },
                child: Text("登录", style: TextStyle(fontSize: 16, color: Colors.blue)),
              ),
              TextButton(
                onPressed: () {
                  controller.goRegister();
                },
                child: Text("注册", style: TextStyle(fontSize: 16, color: Colors.blue)),
              )
            ],
          ),
        ),
      ),
    );
  }
}