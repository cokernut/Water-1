import 'dart:math';

import '../config/key.dart';

class MessageUtil {
  static String createMessageKey(int moduleCmd, int reqCmd) {
    // int cmd = moduleCmd * pow(2, 16).toInt() + reqCmd;
    int cmd = moduleCmd * 1000000 + reqCmd;
    return WKey.eventMessageHeader + cmd.toString();
  }

  static String createMessageKeyWithCmd(int cmd){
    return WKey.eventMessageHeader + cmd.toString();
  }

  static String decodeWithCmd(int cmd){
    return "${cmd >> 16}====${cmd % (pow(2, 16))}";
  }
}