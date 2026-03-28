
class ErrorManager {
  static void error(int code, Function(int code) onError) {
    switch(code) {
      case 1001:

        break;
      default:
        onError(code);
    }
  }
}