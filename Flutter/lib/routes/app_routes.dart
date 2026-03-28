part of 'app_pages.dart';

class AppRoutes {
  static const login = _Paths.login; //登录页
  static const register = login + _Paths.register; //注册
  static const main = _Paths.main; //主页
  static const unknown = _Paths.unknown; //未找到页面界面
  static const messages = main + _Paths.message; //消息页面
  static const call = main + _Paths.call; //通话界面
}

class _Paths {
  static const login = '/login';
  static const register = '/register';
  static const main = '/main';
  static const unknown = '/unknown';
  static const message = '/message';
  static const call = '/call';
}
