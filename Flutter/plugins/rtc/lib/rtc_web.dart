// In order to *not* need this ignore, consider extracting the "web" version
// of your plugin as a separate package, instead of inlining it in the same
// package as the core of your plugin.
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html show window;

import 'package:flutter_web_plugins/flutter_web_plugins.dart';

import 'rtc_platform_interface.dart';

/// A web implementation of the RtcPlatform of the Rtc plugin.
class RtcWeb extends RtcPlatform {
  /// Constructs a RtcWeb
  RtcWeb();

  static void registerWith(Registrar registrar) {
    RtcPlatform.instance = RtcWeb();
  }

  /// Returns a [String] containing the version of the platform.
  @override
  Future<String?> getPlatformVersion() async {
    final version = html.window.navigator.userAgent;
    return version;
  }
}
