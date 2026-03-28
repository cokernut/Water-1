import 'package:rtc/protocol/common.pbenum.dart';
import 'package:rtc/protocol/signal.pbenum.dart';
import 'package:rtc/util/event_bus.dart';
import 'package:rtc/util/message_util.dart';

class PushService {
  static final PushService _instance = PushService._internal();
  factory PushService() => _instance;
  PushService._internal();

  void init() {
    // EventBus().addListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdPushCall.value), receiveCall);
  }

  void unInit() {
    // EventBus().removeListener(MessageUtil.createMessageKey(Module.IdSignal.value, Signal.IdPushCall.value), receiveCall);
  }

  void receiveCall(arg) {

  }
}