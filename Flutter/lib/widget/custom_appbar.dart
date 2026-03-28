import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBar {
  static AppBar appBar(String title){
    return AppBar(
      centerTitle: true,
      backgroundColor: Colors.white,
      shadowColor: Colors.transparent,
      leading: Builder(builder: (BuildContext context) {
        return InkWell(
          //设置事件
          child: const Icon(
            //设置左边的图标
            Icons.arrow_back_ios, //设置图标内容
            color: Colors.black, //设置图标的颜色
          ),
          onTap: () {
            Get.back();
          },
        );
      }),
      title: Text(title, style: TextStyle(color: Colors.black, fontSize: 16)),
    );
  }

  static AppBar appBarNoTitle(){
    return AppBar(
      centerTitle: true,
      backgroundColor: Colors.white,
      shadowColor: Colors.transparent,
      leading: Builder(builder: (BuildContext context) {
        return InkWell(
          //设置事件
          child: const Icon(
            //设置左边的图标
            Icons.arrow_back_ios, //设置图标内容
            color: Colors.black, //设置图标的颜色
          ),
          onTap: () {
            Get.back();
          },
        );
      }),
    );
  }
}