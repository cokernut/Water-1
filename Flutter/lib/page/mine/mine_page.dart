import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../service/user_service.dart';
import 'mine_controller.dart';

class MinePage extends StatelessWidget {
  MinePage({super.key});

  // 注意：final导致的内存无法释放的问题
  // final MineController controller = Get.put(MineController());
  MineController controller = Get.put(MineController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('个人信息'),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text("用户名：${Get.find<UserService>().user.value.userName}"),
                Text("用户ID：${Get.find<UserService>().user.value.userId}"),
                Text("IM ID：${Get.find<UserService>().user.value.imUserId}"),
                SizedBox(height: 20),
                InkWell(
                  onTap: controller.connect,
                  child: Text("连接WebSocket"),
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: controller.disconnect,
                  child: Text("断开WebSocket"),
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: controller.imConnect,
                  child: Text("连接IM"),
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: controller.imDisconnect,
                  child: Text("断开IM"),
                ),
                SizedBox(height: 20),
                InkWell(
                  onTap: controller.logout,
                  child: Text("退出登录"),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}