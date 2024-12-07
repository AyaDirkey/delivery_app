import 'package:flutter/material.dart';
import 'package:frontend/controller/hompage_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class HomePage extends StatelessWidget {
  const HomePage ({super.key});

  @override
  Widget build(BuildContext context) {
    HomePageControllerImp controller = Get.put(HomePageControllerImp());
    return  Scaffold(
      appBar: AppBar(
        title: const Text('HomePage'),
      ),
      body: Container(child: Text("Hello ${controller.firstName} your id is ${controller.id}")),
    );
  }
}