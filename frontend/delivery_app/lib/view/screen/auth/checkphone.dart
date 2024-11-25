import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/checkphone_controller.dart'; 
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/auth/custombuttonauth.dart';
import 'package:frontend/view/widget/auth/customtextbodyauth.dart';
import 'package:frontend/view/widget/auth/customtextformauth.dart';
import 'package:frontend/view/widget/auth/customtexttitleauth.dart'; 
import 'package:get/get.dart';

class CheckPhone extends StatelessWidget {
  const CheckPhone({super.key});

  @override
  Widget build(BuildContext context) {
    CheckPhoneControllerImp controller =
        Get.put(CheckPhoneControllerImp());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: AppColor.redColor,
        elevation: 0.0,
        title: Text('App Name'.tr,
            style: Theme.of(context)
                .textTheme
                .headlineLarge!
                .copyWith(color: AppColor.gray)),
      ),
      body: Container(
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: ListView(children: [
          const SizedBox(height: 20),
            CustomTextTitleAuth(text: "OTP Verification".tr),
          const SizedBox(height: 10),
            CustomTextBodyAuth(
              text:
                  "Enter the OTP sent to your phone number".tr),
          const SizedBox(height: 15),
          
          CustonTextFormAuth(
            mycontroller: controller.phone,
            hinttext: "****".tr,
            iconData: Icons.email_outlined,
            labeltext: "OTP".tr,
            // mycontroller: ,
          ),
          CustomButtomAuth(text: "Verfiy & Continue".tr, onPressed: () {
            controller.goToHomePage() ; 
          }),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }
}

