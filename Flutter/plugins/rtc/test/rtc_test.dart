import 'package:flutter_test/flutter_test.dart';
import 'package:rtc/rtc.dart';
import 'package:rtc/rtc_platform_interface.dart';
import 'package:rtc/rtc_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockRtcPlatform
    with MockPlatformInterfaceMixin
    implements RtcPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final RtcPlatform initialPlatform = RtcPlatform.instance;

  test('$MethodChannelRtc is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelRtc>());
  });

  test('getPlatformVersion', () async {
    RTC rtcPlugin = RTC();
    MockRtcPlatform fakePlatform = MockRtcPlatform();
    RtcPlatform.instance = fakePlatform;

    expect(await rtcPlugin.getPlatformVersion(), '42');
  });
}
