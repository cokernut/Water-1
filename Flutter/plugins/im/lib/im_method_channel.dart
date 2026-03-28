import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:im/controller/im_controller.dart';
import 'package:im/im.dart';

import 'config/enum.dart';
import 'im_platform_interface.dart';
import 'model/im_message.dart';

/// An implementation of [ImPlatform] that uses method channels.
class MethodChannelIm extends ImPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('im');

  @override
  Future<IMTextMessage?> createTextMessage(
      IMMessageType type, String targetId,  String text) async {
    Map<String, dynamic> result = {
      "messageType": type.index,
      "sendId": IMController().userId,
      "targetId": targetId,
      "content": {
        "text":text,
      }
    };
    IM().log("[RC:Flutter] engine:createTextMessage arguments: $result");
    return IMTextMessage.fromJson(Map<String, dynamic>.from(result));
  }

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
