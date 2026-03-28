class RTCKey {

  ///
  /// 本地存储Key   local前缀
  ///
  static const String localUserToken = 'rtclocalUserToken'; //用户Token

  ///
  /// 事件key EventBud  event前缀
  ///
  static const String eventMessageHeader = 'rtcMessage'; // webSocket 前缀
  static const String eventWebSocketState = 'rtcEventWebSocketState'; // webSocket 状态通知
  static const String eventNetworkState = 'rtcEventNetworkState'; // 网络变化 状态通知
  static const String eventLifecycleState = 'rtcEventLifecycleState'; //  前后台 状态通知

}
