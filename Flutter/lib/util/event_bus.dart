import 'log_util.dart';

typedef EventCallback = Function(dynamic arg);

//事件总线
class EventBus{
  static final EventBus _instance = EventBus._internal();
  factory EventBus() => _instance;
  EventBus._internal();

  final Map<String, List<EventCallback>> _events = {};

  //设置事件监听，当有人调用 commit ，并且 eventKey 一样的时候会触发此方法
  void addListener(String eventKey, EventCallback callback) {
    if (eventKey.isEmpty) return;
    if (_events[eventKey] == null) {
      List<EventCallback> list = [callback];
      _events[eventKey] = list;
    } else {
      if (!(_events[eventKey])!.contains(callback)) {
        (_events[eventKey])?.add(callback);
      }
    }
  }

  /// 移除指定key的监听
  /// callback 空的时候移除指定key的全部监听
  /// callback不为空的时候移除指定监听
  void removeListener(String eventKey, [EventCallback? callback]) {
    if (eventKey.isEmpty) return;
    if (callback == null) {
      _events.remove(eventKey);
    } else {
      (_events[eventKey])?.remove(callback);
    }
  }

  /// 移除所有的监听
  void removeAllListener() {
    _events.clear();
  }

  ///发送事件
  void commit(String eventKey, Object? arg) {
    if (eventKey.isEmpty) return;
    var list = _events[eventKey];
    if (list != null) {
      for (final callback in list) {
        try {
          LogUtil.d("EventBus=====$arg===");
          callback(arg);
        } catch (e) {
          LogUtil.d("EventBus======$e");
        }
      }
    }
  }
}

