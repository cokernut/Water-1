import 'package:get/get.dart';
import '../../common/app_data.dart';
import '../../common/base_controller.dart';
import '../../common/zin_manager.dart';
import '../../config/api.dart';
import '../../net/ws.dart';
import '../../service/user_service.dart';

class MineController extends BaseController {


  @override
  void onInit() {
    super.onInit();
    //保存token
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void connect() {
    //WebSocket链接
    WS().connect(Api().webSocketHost + Get.find<UserService>().user.value.token);
  }

  void disconnect() {
    WS().disconnect();
  }


  void imConnect() {
    ZinManager().imEngine.connect(Get.find<UserService>().user.value.imToken);
  }

  void imDisconnect() {
    ZinManager().imEngine.disconnect();
  }

  void logout() {
    AppData().exitLogin();
    AppData().goLoginPage();
  }
}
