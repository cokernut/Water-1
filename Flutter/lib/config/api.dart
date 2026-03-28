
import '../common/app_data.dart';
import '../common/enum.dart';
import '../util/log_util.dart';

class Api {
  static final Api _instance = Api._internal();

  factory Api() => _instance;

  Api._internal();

  static const String proHost = "s://127.0.0.1:8000"; //Pro
  static const String uatHost = "s://127.0.0.1:8000"; //Uat
  static const String sitHost = "s://127.0.0.1:8000"; //Sit
  static const String devHost = "://192.168.19.111:8000"; //Dev

  // Api接口域名
  get httpHost {
    switch (AppData().platformType) {
      case PlatformType.dev:
        return "http$devHost/";
      case PlatformType.sit:
        return "http$sitHost/";
      case PlatformType.uat:
        return "http$uatHost/";
      case PlatformType.pro:
        return "http$proHost/";
      default:
        return "http$proHost/";
    }
  }

  get webSocketHost {
    LogUtil.d("AppData().platformType====${AppData().platformType}");
    switch (AppData().platformType) {
      case PlatformType.dev:
        LogUtil.d("AppData().platformType===111=${AppData().platformType}");
        return "ws$devHost/api/v1/ws/";
      case PlatformType.sit:
        return "ws$sitHost/api/v1/ws/";
      case PlatformType.uat:
        return "ws$uatHost/api/v1/ws/";
      case PlatformType.pro:
        LogUtil.d("AppData().platformType===6666=${AppData().platformType}");
        return "ws$proHost/api/v1/ws/";
      default:
        LogUtil.d("AppData().platformType===5555=${AppData().platformType}");
        return "ws$proHost/api/v1/ws/";
    }
  }

  /// 注册
  static const register = "api/v1/register";
  /// 登录
  static const String login = "api/v1/login";
  /// 刷新token
  static const String refreshToken = "api/v1/refreshToken";
  //自动登录
  static const String autoLogin = "api/v1/autoLogin";
  //添加好友
  static const String addFriend = "api/v1/addFriend";
  //同意添加好友
  static const String agreeFriend = "api/v1/agreeFriend";
  //获取好友列表
  static const String getFriendList = "api/v1/getFriendList";
  //获取自己的信息
  static const String getSelfInfo = "api/v1/getSelfInfo";
  //获取用户信息
  static const String getUserInfo = "api/v1/getUserInfo";

}
