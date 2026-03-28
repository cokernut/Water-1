import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:water/widget/water_refresher.dart';
import '../common/enum.dart';
import '../page/common/unknown_page.dart';
import '../routes/app_pages.dart';
import '../service/app_lifecycle_service.dart';
import '../service/network_service.dart';
import '../service/push_service.dart';
import '../service/user_service.dart';
import '../util/local_storage.dart';
import '../util/log_file_util.dart';
import '../util/log_util.dart';

import 'common/app_data.dart';
import 'config/api.dart';
import 'config/key.dart';
import 'generated/l10n.dart';
import 'net/http.dart';

Future<void> main() async {
  // 引擎初始化完成
  WidgetsFlutterBinding.ensureInitialized();
  // 这里可以写一些显示页面之前的功能
  await LocalStorage().init();
  await LogFileUtil().initFile();
  await initServices();
  await AppData().initData();
  if(AppData().platformType == PlatformType.pro) {
    LogUtil.init(false);
  } else {
    LogUtil.init(true);
  }
  await AppData().loadDeviceInfo();

  FlutterError.onError = (FlutterErrorDetails details) {
    //获取 widget build 过程中出现的异常错误
    printError(details);
  };

  //自动登录
  ConnectivityResult result = await Connectivity().checkConnectivity();
  if (result == ConnectivityResult.none) {
    startPage(AppPages.login);
  } else {
    AppData().localUserToken = LocalStorage().getGlobalString(WKey.localUserToken);
    if (AppData().localUserToken.isNotEmpty) {
      autoLogin(() {
        startPage(AppPages.main);
      }, () {
        startPage(AppPages.login);
      });
    } else {
      startPage(AppPages.login);
    }
  }
}

void printError(FlutterErrorDetails details) {
  final errorMsg = {
    "exception": details.exceptionAsString(),
    "stackTrace": details.stack.toString(),
  };
  LogUtil.i("reportErrorAndLog : $errorMsg");
}

Future<void> initServices() async {
  await Get.putAsync(() => NetworkService().init());
  await Get.putAsync(() => AppLifecycleService().init());
  await Get.putAsync(() => UserService().init());
  await Get.putAsync(() => PushService().init());
}

void autoLogin(Function() main, Function() login) {
    LogUtil.d("AutoLogin=======");
    var params = <String, String>{};
    params["token"] = AppData().localUserToken;
    Http.post<Map>(Api.autoLogin, params, (data) => {
      LogUtil.d("AutoLogin===data===$data"),
      //请求回来
      Get.find<UserService>().user.value.token = data["token"],
      Get.find<UserService>().user.value.userId = data["userId"],
      Get.find<UserService>().user.value.userName = data["username"],
      Get.find<UserService>().user.value.imToken = data["imToken"],
      Get.find<UserService>().user.value.imUserId = data["imUserId"],
      AppData().localUserToken = data["token"],
      main(),
    }, onError: (code, msg) => {
      login()
    });
}

startPage(String page){
  runZonedGuarded(() async {
    runApp(GetMaterialApp(
      defaultTransition: Transition.fadeIn,
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback:(deviceLocale, supportedLocales) {
        LogUtil.d("当前系统语言：====${deviceLocale!.countryCode}");
        if(deviceLocale.countryCode=="US"){

        } else if(deviceLocale.countryCode=="CN"){

        } else {

        }
        return null;
      },
      supportedLocales: S.delegate.supportedLocales,
      // locale: const Locale('zh'),
      title: "water",
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
            systemOverlayStyle: SystemUiOverlayStyle.dark
        ),
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      debugShowCheckedModeBanner: false,
      builder: (BuildContext context, Widget? child) {
          // return ScreenUtilInit(
          // 用20.w, 20.h, 20.sp的方式进行适配
          //   designSize: const Size(360, 720),
          //   //解决软键盘不会把输入框顶上去的问题
          //   useInheritedMediaQuery: true,
          //   builder: (BuildContext context, Widget? child) {
          //      return MediaQuery(
                      //设置字体不随系统字体大小而改变
        //             data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
        //             child: Material(child: child ?? const UnknownPage()),
        //           );
          //   },
          //   child: child,
          // );

          return Material(child: RefreshConfiguration(
              headerBuilder: () => waterClassicHeader,
              // 配置默认头部指示器,假如你每个页面的头部指示器都一样的话,你需要设置这个
              footerBuilder: () => waterClassicFooter,
              // 配置默认底部指示器
              headerTriggerDistance: 80,
              // 头部触发刷新的越界距离
              springDescription: const SpringDescription(stiffness: 170, damping: 16, mass: 1.9),
              // 自定义回弹动画,三个属性值意义请查询flutter api
              maxOverScrollExtent: 100,
              //头部最大可以拖动的范围,如果发生冲出视图范围区域,请设置这个属性
              maxUnderScrollExtent: 0,
              // 底部最大可以拖动的范围
              enableScrollWhenRefreshCompleted: true,
              //这个属性不兼容PageView和TabBarView,如果你特别需要TabBarView左右滑动,你需要把它设置为true
              enableLoadingWhenFailed: true,
              //在加载失败的状态下,用户仍然可以通过手势上拉来触发加载更多
              hideFooterWhenNotFull: false,
              // Viewport不满一屏时,禁用上拉加载更多功能
              enableBallisticLoad: true,
              // 可以通过惯性滑动触发加载更多
              child: child ?? const UnknownPage()));
      },
      unknownRoute: AppPages.unknownRoute,
      initialRoute: page,
      getPages: AppPages.routes,
    ));
  }, (error, stackTrace) {
      //没被我们catch的异常
      printError(FlutterErrorDetails(stack: stackTrace, exception: error));
    },
  );
}