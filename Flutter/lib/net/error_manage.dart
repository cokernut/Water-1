
import '../widget/toast.dart';

class ErrorManager {
  static void error(int code, Function(int code) onError) {
    switch(code) {
      case 1001:
        Toast.showToast("error");
        break;
      default:
        onError(code);
    }
  }
}