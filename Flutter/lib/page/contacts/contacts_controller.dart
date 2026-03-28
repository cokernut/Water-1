import 'package:get/get.dart';
import '../../common/base_controller.dart';
import '../../config/api.dart';
import '../../net/http.dart';
import '../../page/contacts/dialog/add_friend_dialog.dart';
import '../../routes/app_pages.dart';
import '../../util/log_util.dart';

import '../../model/friend.dart';

class ContactsController extends BaseController {

  var friends = <Friend>[].obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    getFriendList();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void addFriend() {
    AddFriendDialog().show();
  }

  void getFriendList() {
    Http.get<List>(Api.getFriendList, (data) => {
      LogUtil.d("getFriendList===data===$data"),
      friends.value = data.map((e) => Friend.fromJson(e)).toList(),
    }, onError: (code, msg) => {

    });
  }

  void goMessage(int index) {
    Get.toNamed(AppRoutes.messages, arguments:{
      "username": friends[index].username,
      "imUserId":friends[index].imUserId,
      "userId":friends[index].userId
    });
  }
}
