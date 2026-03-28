import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widget/custom_appbar.dart';
import 'message_controller.dart';
import 'message_item.dart';

class MessagePage extends GetView<MessageController> {
  const MessagePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AppBar appBar = CustomAppBar.appBar(controller.username);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: appBar,
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.topCenter,
              child: AnimatedList(
                key: controller.listKey,
                controller: controller.scrollController,
                reverse: true,
                shrinkWrap: true,
                initialItemCount: controller.messages.length,
                itemBuilder: (BuildContext context, int index, Animation<double> animation) {
                  return MessageItem(controller.messages[controller.messages.length - 1 - index]);
                },
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
            color: Colors.grey[200],
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    // autofocus: true,
                    focusNode: controller.focusNode,
                    controller: controller.textEditingController,
                    decoration: const InputDecoration(hintText: 'Enter your message'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    controller.sendMessage();
                  },
                ),
              ],
            ),
          ),
          Container(
            height: 60.0,
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    controller.callVoice();
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.mic),
                      SizedBox(height: 4.0),
                      Text('Voice'),
                    ],
                  ),
                ),
                const SizedBox(width: 24.0),
                InkWell(
                  onTap: () {
                    controller.callVideo();
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.videocam),
                      SizedBox(height: 4.0),
                      Text('Video'),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}