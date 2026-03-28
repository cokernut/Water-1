import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'rtc_method_channel.dart';

abstract class RtcPlatform extends PlatformInterface {
  /// Constructs a RtcPlatform.
  RtcPlatform() : super(token: _token);

  static final Object _token = Object();

  static RtcPlatform _instance = MethodChannelRtc();

  /// The default instance of [RtcPlatform] to use.
  ///
  /// Defaults to [MethodChannelRtc].
  static RtcPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [RtcPlatform] when
  /// they register themselves.
  static set instance(RtcPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
