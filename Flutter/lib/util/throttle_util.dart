//防止重复点击
class ThrottleUtil {
  DateTime? lastPopTime;

  ///防止重复点击
  ///func 要执行的方法
  void throttle(Function func, {int milliseconds = 500}) {
    Duration delay = Duration(milliseconds: milliseconds);
    // 防重复提交
    if (lastPopTime == null || DateTime.now().difference(lastPopTime!) > delay) {
      lastPopTime = DateTime.now();
      func();
    } else {
      //lastPopTime = DateTime.now();
    }
  }
}
