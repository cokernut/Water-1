import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../service/user_service.dart';

///SharedPreferences 本地存储
class LocalStorage {

  static final LocalStorage _instance = LocalStorage._internal();
  factory LocalStorage() => _instance;
  LocalStorage._internal();
  late SharedPreferences prefs;

  init() async {
    prefs = await SharedPreferences.getInstance();
  }

  ///存全局数据
  void saveData(String key , Object value) {
    if(value is  int ){
      prefs.setInt(key, value);
    }else if(value is double){
      prefs.setDouble(key, value);
    }else if(value is bool){
      prefs.setBool(key, value);
    }else if(value is String){
      prefs.setString(key, value);
    }else if(value is List<String>){
      prefs.setStringList(key, value);
    }  else {
      throw Exception("error type");
    }
  }

  /// 取全局数据
  Object? getData(String key ,Object defaultValue) {
    if(defaultValue is  int) {
      return prefs.getInt(key) ?? defaultValue;
    }
    else if(defaultValue is  double) {
      return prefs.getDouble(key) ?? defaultValue;
    }
    else if(defaultValue is bool) {
      return prefs.getBool(key) ?? defaultValue;
    }
    else if(defaultValue is String) {
      return prefs.getString(key) ?? defaultValue;
    }
    else if(defaultValue is List) {
      return prefs.getStringList(key) ?? [];
    }
    else {
      throw Exception("error type");
    }
  }

  ///存用户数据
  void saveUserData(String key , Object value) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    saveData(key, value);
  }

  /// 取用户数据
  Object? getUserData(String key ,Object defaultValue) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    return getData(key, defaultValue);
  }

  saveGlobalString(String key, value) {
    prefs.setString(key, value);
  }

  getGlobalString(String key, {String defaultValue = ""}) {
    return prefs.getString(key) ?? defaultValue;
  }

  saveGlobalInt(String key, value) {
    prefs.setInt(key, value);
  }

  getGlobalInt(String key, {int defaultValue = 0}) {
    return prefs.getInt(key) ?? defaultValue;
  }

  saveGlobalDouble(String key, value) {
    prefs.setDouble(key, value);
  }

  getGlobalDouble(String key, {double defaultValue = 0.0}) {
    return prefs.getDouble(key) ?? defaultValue;
  }

  saveGlobalBool(String key, value) {
    prefs.setBool(key, value);
  }

  getGlobalBool(String key, {bool defaultValue = false}) {
    return prefs.getBool(key) ?? defaultValue;
  }

  saveGlobalStringList(String key, value) {
    prefs.setStringList(key, value);
  }

  getGlobalStringList(String key) {
    return prefs.getStringList(key) ?? [];
  }

  saveUserString(String key, value) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    prefs.setString(key, value);
  }

  getUserString(String key, {String defaultValue = ""}) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    return prefs.getString(key) ?? defaultValue;
  }

  saveUserInt(String key, value) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    prefs.setInt(key, value);
  }

  getUserInt(String key, {int defaultValue = 0}) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    return prefs.getInt(key) ?? defaultValue;
  }

  saveUserDouble(String key, value) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    prefs.setDouble(key, value);
  }

  getUserDouble(String key, {double defaultValue = 0.0}) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    return prefs.getDouble(key) ?? defaultValue;
  }

  saveUserBool(String key, value) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    prefs.setBool(key, value);
  }

  getUserBool(String key, {bool defaultValue = false}) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    return prefs.getBool(key) ?? defaultValue;
  }

  saveUserStringList(String key, value) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    prefs.setStringList(key, value);
  }

  getUserStringList(String key) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    return prefs.getStringList(key) ?? [];
  }

  remove(String key) {
    prefs.remove(key);
  }

  clear(String key) {
    prefs.clear();
  }

  removeUserData(String key) {
    key = Get.find<UserService>().user.value.userId.toString() + key;
    prefs.remove(key);
  }

  removeGlobalData(String key) {
    prefs.remove(key);
  }
}
