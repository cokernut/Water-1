import 'package:logger/logger.dart';

import '../widget/toast.dart';
import 'local_storage.dart';
import 'log_file_util.dart';

import 'package:flutter/widgets.dart';


class ConsoleOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    for (var line in event.lines) {
      debugPrint(line, wrapWidth: 120);
      LogFileUtil().writeLog(line);
    }
  }
}

class LogUtil {
  static var isDebug = true;
  static var logger = Logger(
      printer: PrettyPrinter(
          methodCount: 2, // Number of method calls to be displayed
          errorMethodCount: 8, // Number of method calls if stacktrace is provided
          lineLength: 120, // Width of the output
          colors: true, // Colorful log messages
          printEmojis: false, // Print an emoji for each log message
          printTime: true // Should each log print contain a timestamp
      ),
      output: ConsoleOutput()
  );

  static void init(bool debug) {
    isDebug = debug;
    if (!isDebug) {
      isDebug = LocalStorage().getGlobalBool("enabledLog");
    }
  }

  static void setLog() {
    isDebug = !isDebug;
    LocalStorage().saveGlobalBool("enabledLog", isDebug);
    if (isDebug) {
      Toast.showToast("open log");
    } else {
      Toast.showToast("close log");
    }
  }

  //仅Debug模式可见
  static void d(dynamic obj) {
    if (isDebug) {
      logger.d(obj);
    }
  }

  static void t(dynamic obj) {
    logger.t(obj);
  }

  static void i(dynamic obj) {
    logger.i(obj);
  }
}