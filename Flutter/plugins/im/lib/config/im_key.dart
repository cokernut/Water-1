class IMKey {

  ///
  /// 本地存储Key   local前缀
  ///
  static const String localUserToken = 'imlocalUserToken'; //用户Token

  ///
  /// 事件key EventBud  event前缀
  ///
  static const String eventMessageHeader = 'imMessage'; // webSocket 前缀
  static const String eventWebSocketState = 'imEventWebSocketState'; // webSocket 状态通知
  static const String eventNetworkState = 'imEventNetworkState'; // 网络变化 状态通知
  static const String eventLifecycleState = 'imEventLifecycleState'; //  前后台 状态通知

}
