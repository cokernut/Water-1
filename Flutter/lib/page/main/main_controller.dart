import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../common/base_controller.dart';
import '../../common/zin_manager.dart';
import '../../config/api.dart';
import '../../config/key.dart';
import '../../net/ws.dart';
import '../../net/ws_util.dart';
import '../../page/contacts/contacts_page.dart';
import '../../page/message/message_list_page.dart';
import '../../page/mine/mine_page.dart';
import '../../service/user_service.dart';
import '../../util/event_bus.dart';
import '../../util/local_storage.dart';
import '../../util/log_util.dart';
import '../../widget/toast.dart';

class MainController extends BaseController {
  var selectedIndex = 0.obs;
  int backTime = 0;
  PageController pageController = PageController(keepPage: true);

  List<Widget> pages = [MessageListPage(), ContactsPage(), MinePage()];

  @override
  void onInit() {
    super.onInit();
    //保存token
    LocalStorage().saveGlobalString(WKey.localUserToken, Get.find<UserService>().user.value.token);
    EventBus().addListener(WKey.eventWebSocketState, webSocketState);
    // WebSocket链接
    WS().connect(Api().webSocketHost + Get.find<UserService>().user.value.token);
    ZinManager().init( Get.find<UserService>().user.value.imToken);
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    EventBus().removeListener(WKey.eventWebSocketState, webSocketState);
    super.onClose();
  }

  webSocketState(arg) {
    LogUtil.d("eventWebSocketState=======$arg");
    if (arg == WSStatus.open) {

    } else if (arg == WSStatus.close) {

    } else if (arg == WSStatus.error) {

    }
  }

  Future<bool> willPop() {
    if (DateTime.now().millisecondsSinceEpoch - backTime > 2000) {
      backTime = DateTime.now().millisecondsSinceEpoch;
      Toast.showToast("再次返回退出应用");
      return Future.value(false);
    } else {
      backTime = DateTime.now().millisecondsSinceEpoch;
      return Future.value(true);
    }
  }

  void itemClick(int index) {
    selectedIndex.value = index;
    pageController.jumpToPage(index);
  }

  void onPageChanged(int index) {
    selectedIndex.value = index;
  }
}
