import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'rtc_platform_interface.dart';

/// An implementation of [RtcPlatform] that uses method channels.
class MethodChannelRtc extends RtcPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('rtc');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
