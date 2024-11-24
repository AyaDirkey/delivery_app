import 'package:flutter/material.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ShareLocation extends GetView<ShareloactionControllerImp> {
  const ShareLocation({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ShareloactionControllerImp()) ; 
    return  Scaffold(
      appBar: AppBar(
        title: const Text('location'),
      ),
      body: Container(
        child: Column(
          children: [
            const Text("location"),
            MaterialButton(
              onPressed: (){
                controller.next();
              },
              child: Text("Sign in"),
            )
          ],
        )
        ),
    );
  }
}