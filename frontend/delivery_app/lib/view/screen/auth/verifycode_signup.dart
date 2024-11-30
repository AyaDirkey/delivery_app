import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/verifycode_controller.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/view/widget/auth/custome_verifypage.dart'; 
import 'package:get/get.dart';

class VerfiyCodeSignUp extends StatelessWidget {
  const VerfiyCodeSignUp({super.key}); 

  @override
  Widget build(BuildContext context) {
    VerifyCodeControllerImp controller =
        Get.put(VerifyCodeControllerImp());
    controller.setNextPage(AppRoute.homePage); 
    return CustomeVerifypage(controller: controller,);
    
  }
}