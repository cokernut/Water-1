import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'message_list_controller.dart';


class MessageListPage extends StatelessWidget {
  MessageListPage({super.key});

  // 注意：final导致的内存无法释放的问题
  // final MessageListController controller = Get.put(MessageListController());
  MessageListController controller = Get.put(MessageListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('消息'),
      ),
      body: CustomScrollView(
        slivers: [

        ],
      ),
    );
  }
}