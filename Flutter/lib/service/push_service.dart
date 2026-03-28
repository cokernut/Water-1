import 'package:get/get.dart';
import '../page/contacts/dialog/friend_apply_dialog.dart';
import '../protocol/common.pbenum.dart';
import '../protocol/friend.pb.dart';
import '../protocol/friend.pbenum.dart';
import '../util/event_bus.dart';
import '../util/message_util.dart';

class PushService extends GetxService {

  Future<PushService> init() async {
    return this;
  }

  @override
  void onInit() {
    super.onInit();
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdFriend.value, Friend.IdPushAddFriend.value), friendApply);
    EventBus().addListener(MessageUtil.createMessageKey(Module.IdFriend.value, Friend.IdPushAgreeFriend.value), friendAgree);
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  //好友请求
  void friendApply(data) {
    PushAddFriend addFriend = PushAddFriend.fromBuffer(data);
    FriendApplyDialog().show(addFriend.userId);
  }

  //已同意好友
  void friendAgree(data) {
    PushAgreeFriend agreeFriend = PushAgreeFriend.fromBuffer(data);
  }
}
