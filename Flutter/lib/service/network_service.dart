import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';
import '../config/key.dart';
import '../util/event_bus.dart';
import '../util/log_util.dart';
import '../widget/toast.dart';

class NetworkService extends GetxService {

  Future<NetworkService> init() async {
    return this;
  }

  @override
  void onReady() {
    super.onReady();
    networkListener();
  }

  //监听网络变化
  void networkListener() {
    Connectivity().onConnectivityChanged.listen((ConnectivityResult result) {
      LogUtil.d("网络变化======$result");
      EventBus().commit(WKey.eventNetworkState, result);
      if (result == ConnectivityResult.none) {
        Toast.showToast("无法连接网络");
      } else {

      }
    });
  }
}
