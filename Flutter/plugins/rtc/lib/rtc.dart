import 'engine/rtc_engine.dart';
import 'rtc_platform_interface.dart';

typedef Log = Function(String log);

class RTC {
  static final RTC _instance = RTC._internal();
  factory RTC() => _instance;
  RTC._internal();

  RTCEngine? engine;

  Log log = (log) {
    print(log);
  };

  void init() {

  }

  RTCEngine createEngine() {
    engine = RTCEngine();
    return engine!;
  }

  Future<String?> getPlatformVersion() {
    return RtcPlatform.instance.getPlatformVersion();
  }
}
