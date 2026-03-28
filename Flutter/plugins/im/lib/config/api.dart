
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

  static const String proIMHost = "://192.168.19.111:6000"; //Pro
  static const String sitIMHost = "s://127.0.0.1:8000"; //Sit
  static const String uatIMHost = "s://127.0.0.1:8000"; //Sit
  static const String devIMHost = "://192.168.19.111:6000"; //Dev


  get imHost => (PlatformType platformType) {
    switch (platformType) {
      case PlatformType.dev:
        return "ws$devIMHost/api/v1/ws/";
      case PlatformType.sit:
        return "ws$sitIMHost/api/v1/ws/";
      case PlatformType.uat:
        return "ws$uatIMHost/api/v1/ws/";
      case PlatformType.pro:
        return "ws$proIMHost/api/v1/ws/";
      default:
        return "ws$proIMHost/api/v1/ws/";
    }
  };
}
