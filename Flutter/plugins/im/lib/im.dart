
import 'engine/im_engine.dart';
import 'im_platform_interface.dart';

typedef Log = Function(String log);

class IM {
  static final IM _instance = IM._internal();
  factory IM() => _instance;
  IM._internal();

  IMEngine? engine;

  Log log = (log) {
    print(log);
  };

  void init() {

  }

  IMEngine createEngine() {
    engine = IMEngine();
    return engine!;
  }

  Future<String?> getPlatformVersion() {
    return ImPlatform.instance.getPlatformVersion();
  }
}