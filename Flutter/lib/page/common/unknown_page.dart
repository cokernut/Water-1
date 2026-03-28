import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../page/common/unknown_controller.dart';

class UnknownPage extends GetView<UnknownController> {
  const UnknownPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width:double.infinity,
      height:double.infinity,
      color: Colors.black12,
      child: const Text("未找到页面", style: TextStyle(fontSize: 40, color: Colors.white)),
    );
  }
}