import 'package:im/config/api.dart';
import 'package:im/controller/im_controller.dart';
import 'package:im/ws/ws.dart';

import '../config/enum.dart';
import '../im_platform_interface.dart';
import '../model/im_message.dart';

typedef OnMessageReceived = Function(IMMessage message);

class IMEngine {
  OnMessageReceived? onMessageReceived;

  void connect(String token, [PlatformType platformType = PlatformType.pro]) {
    IMController().addListener();
    WS().connect(Api().imHost(platformType) + token);
  }

  void disconnect() {
    IMController().removeListener();
    WS().disconnect();
  }

  void sendMessage(IMMessage message) {
    IMController().sendMessage(message);
  }

  /// 构建文本消息
  /// - [type] 会话类型，
  /// - [targetId] 会话 ID
  /// - [channelId] 频道 ID，仅支持超级群使用，其他会话类型传 null 即可。
  /// - [text] 文本内容
  /// - [返回值] 文本消息实体
  Future<IMTextMessage?> createTextMessage(
      IMMessageType messageType, String targetId,  String text) async {
    return ImPlatform.instance.createTextMessage(messageType, targetId, text);
  }
}