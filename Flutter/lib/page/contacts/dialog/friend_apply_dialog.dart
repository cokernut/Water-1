import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../config/api.dart';
import '../../../generated/l10n.dart';
import '../../../net/http.dart';
import '../../../util/log_util.dart';
import '../../../widget/toast.dart';

class FriendApplyDialog {

  int userId = 0;

  void dismiss(){
    Get.back();
  }

  void show(int userId) {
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
            Text("好友请求", textAlign: TextAlign.center, style: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold)),
            Text("$userId请求加为好友", textAlign: TextAlign.center, style: TextStyle(fontSize:16, color: Colors.black)),
            InkWell(
              onTap: () {
                LogUtil.d("AgreeFriend=======$userId");
                var params = <String, dynamic>{};
                params["userId"] = userId;
                Http.post(Api.agreeFriend, params, (data) => {
                  LogUtil.d("AgreeFriend===data===$data"),
                  Toast.showToast("添加成功"),
                  Get.back(),
                }, onError: (code, msg) => {
                  Toast.showToast("添加失败"),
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
