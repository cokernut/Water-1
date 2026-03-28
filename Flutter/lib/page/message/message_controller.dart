import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:im/config/enum.dart';
import 'package:im/model/im_message.dart';
import '../../common/base_controller.dart';
import '../../common/zin_manager.dart';
import '../../model/message.dart';

import '../../config/key.dart';
import '../../util/event_bus.dart';
import '../../util/log_util.dart';

class MessageController extends BaseController {

  Map? arguments;
  String username = ""; //对方名字
  String imUserId = ""; //对方imid
  int userId = 0;//对方id
  final TextEditingController textEditingController = TextEditingController();
  final ScrollController scrollController = ScrollController();
  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final focusNode = FocusNode();
  var hasFocus = false.obs;

  final List<Message> messages = [
    Message(text: 'Hi', isMe: false),
    Message(text: 'Hello', isMe: true),
    Message(text: 'Hi', isMe: false),
  ];

  @override
  void onInit() {
    super.onInit();
    arguments = Get.arguments;
    if (arguments != null) {
      if (arguments!.containsKey("username")) {
        username = arguments!["username"];
      }
      if (arguments!.containsKey("imUserId")) {
        imUserId = arguments!["imUserId"];
      }
      if (arguments!.containsKey("userId")) {
        userId = arguments!["userId"];
      }
    }
  }

  @override
  void onReady() {
    super.onReady();
    EventBus().addListener(WKey.eventMessageReceived, messageReceived);
    scrollController.addListener(() {
      // 滑动到底部，加载历史消息
      // if (scrollController.offset >= scrollController.position.maxScrollExtent - 10) {
      if (scrollController.position.atEdge && scrollController.position.pixels != 0) {
        LogUtil.d("loadHistoryMessages====scrollController:${scrollController.offset}===${scrollController.position.maxScrollExtent}==${scrollController.position.minScrollExtent}==${scrollController.position.viewportDimension}==${scrollController.position.toString()}");
        loadHistoryMessages();
      }
    });
    focusNode.addListener(onFocusChanged);
  }

  @override
  void onClose() {
    EventBus().removeListener(WKey.eventMessageReceived, messageReceived);
    focusNode.removeListener(onFocusChanged);
    focusNode.dispose();
    textEditingController.dispose();
    scrollController.dispose();
    super.onClose();
  }

  void scrollToBottom() {
    scrollController.animateTo(0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut);
  }

  void onFocusChanged() {
    hasFocus.value = focusNode.hasFocus;
  }

  void messageReceived(arg) {
    var msg = arg as IMMessage;
    LogUtil.d("messageReceived=====${msg.toJson()}===$imUserId");
    if(imUserId == msg.sendId) {
      if (msg.messageType == IMMessageType.text) {
        msg = msg as IMTextMessage;
        Message message = Message(text: msg.text??"", isMe: false);
        LogUtil.d("messageReceived=====$message==");
        messages.add(message);
        listKey.currentState?.insertItem(0);
        scrollToBottom();
      }
    }
  }

  Future<void> sendMessage() async {
    var text = textEditingController.text;
    if (text.isNotEmpty) {
      // focusNode.unfocus();
      Message message = Message(text: text, isMe: true);
      messages.add(message);
      textEditingController.clear();
      listKey.currentState?.insertItem(0);
      scrollToBottom();
      IMTextMessage? msg = await ZinManager().imEngine.createTextMessage(IMMessageType.text, imUserId, text);
      if (msg != null) {
        ZinManager().imEngine.sendMessage(msg);
      }
    }
  }

  void loadHistoryMessages() {
    LogUtil.d("=====loadHistoryMessages=====");
    if (messages.length > 15) {
      return;
    }
    List<Message> historyMessages = [
      Message(text: 'What 111111 are you doing?', isMe: false),
      Message(text: 'Nothing 2222222, just hanging out.', isMe: true),
      Message(text: 'What 333333 you doing?', isMe: false),
      Message(text: 'Nothing 44444444, just hanging out.', isMe: true),
      Message(text: 'How are 5555555555', isMe: false),
      Message(text: 'What are 6666666666 doing?', isMe: false),
      Message(text: 'Nothing 777777777, just hanging out.', isMe: true),
    ];
    for (int i = historyMessages.length - 1; i >= 0; i--) {
      messages.insert(0, historyMessages[i]);
      listKey.currentState!.insertItem(messages.length - 1);
    }
  }

  void callVoice() {
    ZinManager().call(imUserId);
  }

  //视频拨打
  void callVideo() {
    ZinManager().call(imUserId);
  }
}
