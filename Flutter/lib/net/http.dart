import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' as GetX;
import '../config/api_config.dart';
import '../config/config.dart';
import '../service/user_service.dart';
import '../util/log_util.dart';
import '../widget/toast.dart';

import '../config/api.dart';

class Http {

  //修改参数的时候要注意影不影响下载
  static final Dio _dio = Dio(BaseOptions(connectTimeout: const Duration(milliseconds: 30000)));

  static Future<void> post<T>(
      String url,
      Map<String, dynamic>? params,
      Function(T data) onSuccess, {
      Function(int code, String msg) onError = error
      }) async {
    int nowTime =  DateTime.now().millisecondsSinceEpoch ~/ 1000;
    Options options = Options(
      contentType: Headers.jsonContentType,
      headers: {
        "auth-token": GetX.Get.find<UserService>().user.value.token,
        "auth-time":nowTime,
        "social-sign": md5.convert(utf8.encode((nowTime.toString()+Config.encryptedSalt))).toString().toLowerCase()
      }
    );
    url = Api().httpHost + url;
    LogUtil.d("Http======$url===$params");
    try {
      Response<String> response = await _dio.post(
        url,
        options: options,
        data: params,
      );
      if (response.statusCode == 200) {
        LogUtil.d("http=====$url===result:${response.data}");
        if (response.data != null) {
          Map<String, dynamic> result = jsonDecode(response.data!);
          if (result["code"] == ApiConfig.httpSuccess) {
            onSuccess(result["data"]);
          } else {
            onError(result["code"], result["msg"]);
          }
        }
      } else {
        LogUtil.d("Http=======$url==onError====${response.statusCode}");
        onError(response.statusCode??-1, "");
      }
    } on DioException catch (e) {
      LogUtil.d("Http=======$url==onError==$e");
      onError(-1, "");
    }
  }

  static Future<void> get<T>(
      String url,
      Function(T data) onSuccess, {
        Function(int code, String msg) onError = error
      }) async {
    int nowTime =  DateTime.now().millisecondsSinceEpoch ~/ 1000;
    Options options = Options(
        contentType: Headers.jsonContentType,
        headers: {
          "auth-token": GetX.Get.find<UserService>().user.value.token,
          "auth-tms":nowTime,
          "social-sign": md5.convert(utf8.encode((nowTime.toString()+Config.encryptedSalt))).toString().toUpperCase()
        }
    );
    url = Api().httpHost + url;
    LogUtil.d("Http======$url==${options.headers.toString()}");
    try {
      Response<String> response = await _dio.get(
        url,
        //queryParameters: params,
        options: options
      );
      if (response.statusCode == 200) {
        LogUtil.d("http=====$url===result:${response.data}");
        if (response.data != null) {
          Map<String, dynamic> result = jsonDecode(response.data!);
          if (result["code"] == ApiConfig.httpSuccess) {
            onSuccess(result["data"]);
          } else {
            onError(result["code"], result["msg"]);
          }
        }
      } else {
        LogUtil.d("Http======onError====${response.statusCode}");
        onError(response.statusCode??-1, "");
      }
    } on DioException catch (e) {
      LogUtil.d("Http======onError==$e");
      onError(-1, "");
    }
  }

  static error(int code, String msg) async {
    ConnectivityResult result = await Connectivity().checkConnectivity();
    if (result == ConnectivityResult.none) {
      Toast.showToast("无法连接网络");
    } else if(code == -1) {
      Toast.showToast("无法连接服务器");
    } else {
      Toast.showToast("服务器异常");
    }
  }

  static Future<void> download(String url, String path,
      Function(int count, int total) progress,
      {Function? onStart,Function? onSuccess, Function? onError}) async {
    try {
      Response response = await _dio.download(
          url, path,
          onReceiveProgress: progress
      );
      if (response.statusCode == 200) {
        if(onSuccess != null) {
          onSuccess();
        }
      } else {
        if(onError != null) {
          onError();
        }
      }
    } on DioException catch (_) {
      if(onError != null) {
        onError();
      }
    }
  }
}