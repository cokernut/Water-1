import 'dart:math';

import 'package:rtc/config/rtc_key.dart';


class MessageUtil {
  static String createMessageKey(int moduleCmd, int reqCmd) {
    // int cmd = moduleCmd * pow(2, 16).toInt() + reqCmd;
    int cmd = moduleCmd * 10000 + reqCmd;
    return RTCKey.eventMessageHeader + cmd.toString();
  }

  static String createMessageKeyWithCmd(int cmd){
    return RTCKey.eventMessageHeader + cmd.toString();
  }

  static String decodeWithCmd(int cmd){
    return "${cmd >> 16}====${cmd % (pow(2, 16))}";
  }
}