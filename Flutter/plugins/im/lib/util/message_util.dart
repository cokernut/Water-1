import 'dart:math';

import 'package:im/config/im_key.dart';


class MessageUtil {
  static String createMessageKey(int moduleCmd, int reqCmd) {
    // int cmd = moduleCmd * pow(2, 16).toInt() + reqCmd;
    int cmd = moduleCmd * 10000 + reqCmd;
    return IMKey.eventMessageHeader + cmd.toString();
  }

  static String createMessageKeyWithCmd(int cmd){
    return IMKey.eventMessageHeader + cmd.toString();
  }

  static String decodeWithCmd(int cmd){
    return "${cmd >> 16}====${cmd % (pow(2, 16))}";
  }
}