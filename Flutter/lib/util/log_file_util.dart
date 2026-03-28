import 'dart:io';

import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';


class LogFileUtil {
  static final LogFileUtil _instance = LogFileUtil._internal();

  LogFileUtil._internal() {
    init();
  }

  factory LogFileUtil() => _instance;

  late RandomAccessFile randomAccessFile;
  late File file; //当前日志文件
  int num = 0;
  DateFormat dateFormat = DateFormat("yyyy-MM-dd HH:mm:ss SSS");
  String cachePath = "";

  void init() {
  }

  // 初始化文件
  Future<void> initFile() async {
    Directory dir = await getTemporaryDirectory();
    cachePath = dir.path;
    bool dirExist = await Directory("$cachePath/logs").exists();
    if(dirExist && Directory("$cachePath/logs").listSync().isNotEmpty) {
      var logPath = Directory("$cachePath/logs").listSync().last.path;
      file = File(logPath);
      bool exist = await file.exists();
      if(!exist) {
        //不存在则创建
        file = await file.create(recursive: true);
      }
      randomAccessFile = await file.open(mode: FileMode.append);
    } else {
      var logPath = "${dir.path}/logs/${DateFormat("yyyy-MM-dd-HH-mm-ss").format(DateTime.now())}.log";
      file = File(logPath);
      bool exist = await file.exists();
      if(!exist) {
        //不存在则创建
        file = await file.create(recursive: true);
      }
      randomAccessFile = await file.open(mode: FileMode.append);
    }

  }

  Future<void> newLogFile() async {
    Directory dir = await getTemporaryDirectory();
    cachePath = dir.path;
    var logPath = "${dir.path}/logs/${DateFormat("yyyy-MM-dd-HH-mm-ss").format(DateTime.now())}.log";

    file = File(logPath);
    bool exist = await file.exists();
    if(!exist) {
      //不存在则创建
      file = await file.create(recursive: true);
    }
    randomAccessFile = await file.open(mode: FileMode.append);
  }

  void flushFile() {
    randomAccessFile.flush();
  }

  // 写日志
  void writeLog(String log) async {
    log = "${dateFormat.format(DateTime.now())} :  $log\n";
    try {
      randomAccessFile.writeStringSync(log);
      num++;
      if (num > 100) {
        num = 0;
        if (randomAccessFile.lengthSync() > (3 << 20)) {
          randomAccessFile.closeSync();
          await newLogFile();
        }
      }
    } catch (e) {
      print(e.toString());
    }
  }

  // 发送日志
  Future<void> sendLog() async {
    print("log==============sendLog");
    randomAccessFile.closeSync();
    await newLogFile();
    Directory dir = Directory("$cachePath/logs");
    List<String> items = [];
    await dir.list().forEach((element) {
      items.add(element.path);
    });
    if (items.length >= 6) {
      // QiNiuUtils().uploadLog(items.sublist(items.length - 6, items.length - 1), QiNiuType.PIC,
      //     success: (data) => {},
      //     error: (error) => {});
    } else {
      // QiNiuUtils().uploadLog(items.sublist(0, items.length - 1), QiNiuType.PIC,
      //     success: (data) => {},
      //     error: (error) => {});
    }
  }

  // 删除日志
  Future<void> deleteLog() async {
    Directory dir = Directory("$cachePath/logs");
    List<String> items = [];
    await dir.list().forEach((element) {
      items.add(element.path);
    });
    DateFormat format = DateFormat("yyyy-MM-dd-HH-mm-ss");
    if (items.length > 10) {
      for (var i = 0; i < items.length; i++) {
        String timeStr = items[i].split("/").last.split(".")[0];
        int num = DateTime.now().difference(format.parse(timeStr)).inDays; //相差几天
        if (num > 7) {
          File file = File(items[i]);
          file.delete();
        }
      }
    }
  }
}
