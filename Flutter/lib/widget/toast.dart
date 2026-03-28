import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart' as ft;

class Toast {

  static void showToast(String text, {ft.Toast length = ft.Toast.LENGTH_SHORT}) {
    ft.Fluttertoast.showToast(
        msg: text,
        toastLength: length,
        gravity: ft.ToastGravity.BOTTOM,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.white,
        textColor: Colors.black,
        fontSize: 16.0);
  }
}