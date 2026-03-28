import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../generated/l10n.dart';

enum SingleAlertType{
  basis,
  noCancel,
  noConfirm
}

class SingleAlertDialog {
  static final SingleAlertDialog instance = SingleAlertDialog._internal();
  factory SingleAlertDialog() => instance;
  SingleAlertDialog._internal();

  String? mConfirmText;
  String? mCancelText;
  Function? mCancel;
  late Function mConfirm;

  void dismiss(){
    Get.back();
  }

  void show(SingleAlertType type, String title, String text, Function confirm, {String? confirmText, String? cancelText, Function? cancel, int? time, bool willPop = true}) {
    mConfirm = confirm;
    mConfirmText = confirmText;
    mCancelText = cancelText;
    mCancel = cancel;
    Get.dialog(Dialog(
      backgroundColor: Colors.transparent,
      child: WillPopScope(
        onWillPop: () {
          return Future.value(willPop);
        },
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
              Text(title, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold,)),
              Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Colors.black)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: button(type),
              ),
            ],
          ),
        ),
      ),
    ),
        barrierColor: Colors.transparent,
        barrierDismissible: false);
  }

  List<Widget> button(SingleAlertType type) {
    List<Widget> list = [];
    if (type == SingleAlertType.noCancel) {
      list.add(confirmBtn());
    } else if (type == SingleAlertType.noConfirm) {
      list.add(cancelBtn());
    } else {
      list.add(cancelBtn());
      list.add(confirmBtn());
    }
    return list;
  }

  Widget confirmBtn() {
    return InkWell(
      onTap: () {
        Get.back();
        mConfirm();
      },
      child: Container(
        alignment: Alignment.center,
        width: 120,
        height: 40,
        decoration: BoxDecoration(
          color: Color(0xff7459FF), //背景渐变
          borderRadius: BorderRadius.circular(20), //3像素圆角
        ),
        child: Text(
          mConfirmText ?? S.current.confirm,
          style: TextStyle(fontSize: 14, color: Colors.white),
        ),
      ),
    );
  }

  Widget cancelBtn() {
    return InkWell(
      onTap: () {
        Get.back();
        if (mCancel != null) {
          mCancel!();
        }
      },
      child: Container(
        alignment: Alignment.center,
        width: 120,
        height: 40,
        decoration: BoxDecoration(
          color: Color(0xffE5EAF6),
          borderRadius: BorderRadius.circular(20), //3像素圆角
        ),
        child: Text(
          mCancelText ?? S.current.cancel,
          style: TextStyle(fontSize: 14, color: Color(0xff434E78)),
        ),
      ),
    );
  }
}
