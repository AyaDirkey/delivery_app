import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/forgetpassword/verifycoderesetpassword_controller%20copy.dart';
import 'package:frontend/view/widget/auth/custom_appbar.dart';
import 'package:frontend/view/widget/auth/custome_verifypage.dart'; 
import 'package:get/get.dart';

class VerfiyCodeResetPassword extends StatelessWidget {
  const VerfiyCodeResetPassword({super.key}); 

  @override
  Widget build(BuildContext context) {
    VerifyCodeResetPasswordControllerImp controller = 
        Get.put(VerifyCodeResetPasswordControllerImp());
    return Scaffold(
      appBar: const CustomAppBar(),
      body: CustomeVerifypage(onPressed: controller.goToResetPassword,)
    );
    
  }
}