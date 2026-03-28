// In order to *not* need this ignore, consider extracting the "web" version
// of your plugin as a separate package, instead of inlining it in the same
// package as the core of your plugin.
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html show window;

import 'package:flutter_web_plugins/flutter_web_plugins.dart';

import 'config/enum.dart';
import 'im_platform_interface.dart';
import 'model/im_message.dart';

/// A web implementation of the ImPlatform of the Im plugin.
class ImWeb extends ImPlatform {
  /// Constructs a ImWeb
  ImWeb();

  static void registerWith(Registrar registrar) {
    ImPlatform.instance = ImWeb();
  }

  @override
  Future<IMTextMessage?> createTextMessage(
      IMMessageType messageType,
      String targetId,
      String text,
      ) async {
    return null;
  }

  /// Returns a [String] containing the version of the platform.
  @override
  Future<String?> getPlatformVersion() async {
    final version = html.window.navigator.userAgent;
    return version;
  }
}
