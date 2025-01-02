import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/acountpage/custom_profilepic.dart';
import 'package:get/get.dart';

class EditAccountPage extends StatelessWidget {
  const EditAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
          backgroundColor: AppColor.background,
          foregroundColor: AppColor.primaryColor,
          centerTitle: true,
          title: Text("Edit Profile".tr),
          titleTextStyle: Theme.of(context).textTheme.titleLarge),
      body: Container(
        padding: const EdgeInsets.all(15),
        child: ListView(
          children: [
            // CustomProfilePicture(
            //   image: controller.profilePicture == null
            //       ? ""
            //       : controller.profilePicture!,
            //   name: controller.firstName!,
            //   radius: 60,
            // ),
          ],
        ),
      ),
    );
  }
}
