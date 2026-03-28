import 'package:get/get.dart';
import '../model/user.dart';

class UserService extends GetxService {

  //用户数据
  var user = User().obs;

  Future<UserService> init() async {
    return this;
  }

  void initData() {
    user.value = User();
  }
}
