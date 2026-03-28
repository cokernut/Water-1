class WKey {
  // static final Config _instance = Config._internal();
  //
  // factory Config() => _instance;
  //
  // Config._internal();

  ///
  /// 本地存储Key   local前缀
  ///
  static const String localUserToken = 'localUserToken'; //用户Token

  ///
  /// 事件key EventBud  event前缀
  ///
  static const String eventMessageHeader = 'appMessage'; // webSocket 前缀
  static const String eventWebSocketState = 'eventWebSocketState'; // webSocket 状态通知
  static const String eventNetworkState = 'eventNetworkState'; // 网络变化 状态通知
  static const String eventLifecycleState = 'eventLifecycleState'; //  前后台 状态通知
  static const String eventMessageReceived = 'eventMessageReceived'; //  收到消息

}
