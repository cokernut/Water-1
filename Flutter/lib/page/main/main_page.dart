import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'main_controller.dart';

class MainPage extends GetView<MainController> {
  const MainPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: controller.willPop,
      child: Scaffold(
        // resizeToAvoidBottomInset: true,
        backgroundColor: Colors.transparent,
        body: PageView(
          controller: controller.pageController,
          onPageChanged: controller.onPageChanged,
          // physics: const NeverScrollableScrollPhysics(),//禁止滑动
          children: controller.pages,
        ),
        bottomNavigationBar: Obx(
          () => BottomNavigationBar(
            items: const <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: Icon(Icons.home_filled),
                label: 'Message',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.add_box_outlined),
                label: 'Contacts',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.account_box_sharp),
                label: 'Mine',
              ),
            ],
            currentIndex: controller.selectedIndex.value,
            selectedItemColor: Colors.amber[800],
            onTap: controller.itemClick,
          ),
        ),
      ),
    );
  }
}
