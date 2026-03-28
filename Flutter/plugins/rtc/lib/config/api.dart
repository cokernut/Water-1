
enum PlatformType {
  dev,
  sit,
  uat,
  pro
}

class Api {
  static final Api _instance = Api._internal();

  factory Api() => _instance;

  Api._internal();

  static const String proRTCHost = "://192.168.19.111:6200"; //Pro
  // static const String uatRTCHost = "s://127.0.0.1:8000"; //Uat
  static const String uatRTCHost = "://192.168.19.111:6200"; //Uat
  static const String sitRTCHost = "://192.168.19.111:6200"; //Sit
  static const String devRTCHost = "://192.168.19.111:6200"; //Dev


  get rtcHost => (PlatformType platformType) {
    switch (platformType) {
      case PlatformType.dev:
        return "ws$devRTCHost/api/v1/ws/";
      case PlatformType.sit:
        return "ws$sitRTCHost/api/v1/ws/";
      case PlatformType.uat:
        return "ws$uatRTCHost/api/v1/ws/";
      case PlatformType.pro:
        return "ws$proRTCHost/api/v1/ws/";
      default:
        return "ws$proRTCHost/api/v1/ws/";
    }
  };
}
