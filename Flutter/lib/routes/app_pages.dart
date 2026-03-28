import 'package:get/get.dart';
import '../middleware/app_middleware.dart';
import '../page/common/common_binding.dart';
import '../page/common/unknown_page.dart';
import '../page/login/login_binding.dart';
import '../page/login/login_page.dart';
import '../page/login/register_page.dart';
import '../page/main/main_binding.dart';
import '../page/main/main_page.dart';
import '../page/message/message_binding.dart';
import '../page/message/message_page.dart';

import '../page/call/call_binding.dart';
import '../page/call/call_page.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const login = AppRoutes.login;
  static const main = AppRoutes.main;

  static final unknownRoute = GetPage(
    name: _Paths.unknown,
    page: () => const UnknownPage(),
    binding: UnknownBinding(),
  );

  static final routes = [
    loginPages,
    mainPages,
  ];

  static final loginPages = GetPage(
    name: _Paths.login,
    page: () => const LoginPage(),
    binding: LoginBinding(),
    middlewares: [
      AppMiddleware()
    ],
    children: [
      GetPage(
        name: _Paths.register,
        page: () => const RegisterPage(),
        binding: RegisterBinding(),
      ),
    ]
  );

  static final mainPages = GetPage(
    name: _Paths.main,
    page: () => const MainPage(),
    binding: MainBinding(),
    middlewares: [
      AppMiddleware()
    ],
    children: [
      messagePages,
      GetPage(
        name: _Paths.call,
        page: () => const CallPage(),
        binding: CallBinding(),
      ),
    ]
  );

  static final messagePages = GetPage(
      name: _Paths.message,
      page: () => const MessagePage(),
      binding: MessageBinding(),
  );
}
