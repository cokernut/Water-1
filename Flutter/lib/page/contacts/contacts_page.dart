import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'contacts_controller.dart';

class ContactsPage extends StatelessWidget {
  ContactsPage({super.key});

  // 注意：final导致的内存无法释放的问题
  // final ContactsController controller = Get.put(ContactsController());
  ContactsController controller = Get.put(ContactsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('通讯录'),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: InkWell(
              onTap: controller.addFriend,
              child: Container(
                padding: EdgeInsets.all(16),
                child: Text("添加好友"),
              ),
            ),
          ),
          Obx(() => SliverList(
              delegate: SliverChildBuilderDelegate((BuildContext context, int index) {
                  return InkWell(
                    onTap: (){
                      controller.goMessage(index);
                    },
                    child: Container(
                      height: 50,
                      padding: EdgeInsets.all(10),
                      child: Text(controller.friends.value[index].username)
                    ),
                  );
                },
                childCount: controller.friends.value.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}