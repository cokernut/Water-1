import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../generated/l10n.dart';
import '../../../net/http.dart';
import '../../../util/log_util.dart';
import '../../../widget/toast.dart';

import '../../../config/api.dart';

class AddFriendDialog {

  int userId = 0;

  void dismiss(){
    Get.back();
  }

  void show() {
    Get.dialog(Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 314,
        height: 206,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFFffffff), //背景
          borderRadius: BorderRadius.circular(8), //圆角
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("添加好友", textAlign: TextAlign.center, style: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold)),
            TextField(
              decoration: const InputDecoration(
                labelText: '用户ID', // 输入框前的标签文本
                hintText: '请输入ID', // 输入框内的提示文本
                prefixIcon: Icon(Icons.person), // 输入框前的图标
                border: OutlineInputBorder(), // 输入框边框样式
              ),
              keyboardType: TextInputType.number, // 输入键盘类型
              textInputAction: TextInputAction.next, // 完成当前输入后跳转到下一个输入框
              onChanged: (value) { // 监听输入内容的变化
                userId = int.parse(value);
              },
              onSubmitted: (value) { // 监听输入完成事件
                // do something
              },
            ),
            InkWell(
              onTap: () {
                LogUtil.d("AddFriend=======$userId");
                var params = <String, dynamic>{};
                params["userId"] = userId;
                Http.post(Api.addFriend, params, (data) => {
                  LogUtil.d("AddFriend===data===$data"),
                  Toast.showToast("申请成功"),
                  Get.back(),
                }, onError: (code, msg) => {
                  Toast.showToast("申请失败"),
                });
              },
              child: Container(
                alignment: Alignment.center,
                width: 120,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xff7459FF), //背景渐变
                  borderRadius: BorderRadius.circular(20), //3像素圆角
                ),
                child: Text(
                  S.current.confirm,
                  style: TextStyle(fontSize: 14, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
        barrierColor: Colors.transparent,
        barrierDismissible: true);
  }
}
