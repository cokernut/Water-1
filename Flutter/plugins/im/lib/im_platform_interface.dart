import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'config/enum.dart';
import 'im_method_channel.dart';
import 'model/im_message.dart';

abstract class ImPlatform extends PlatformInterface {
  /// Constructs a ImPlatform.
  ImPlatform() : super(token: _token);

  static final Object _token = Object();

  static ImPlatform _instance = MethodChannelIm();

  /// The default instance of [ImPlatform] to use.
  ///
  /// Defaults to [MethodChannelIm].
  static ImPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [ImPlatform] when
  /// they register themselves.
  static set instance(ImPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// 构建文本消息
  /// - [type] 会话类型，
  /// - [targetId] 会话 ID
  /// - [channelId] 频道 ID，仅支持超级群使用，其他会话类型传 null 即可。
  /// - [text] 文本内容
  /// - [返回值] 文本消息实体
  Future<IMTextMessage?> createTextMessage(
      IMMessageType messageType, String targetId, String text) async {
    throw UnimplementedError('createTextMessage() has not been implemented.');
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
