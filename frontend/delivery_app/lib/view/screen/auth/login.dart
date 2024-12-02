import 'package:flutter/material.dart';
import 'package:frontend/controller/auth/login_controller.dart';
import 'package:frontend/view/widget/auth/customappbar.dart';
import 'package:frontend/view/widget/auth/custombuttonauth.dart';
import 'package:frontend/view/widget/auth/customtextbodyauth.dart';
import 'package:frontend/view/widget/auth/customtextformauth.dart';
import 'package:frontend/view/widget/auth/customtexttitleauth.dart';
import 'package:frontend/view/widget/auth/textsignup.dart';
import 'package:get/get.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller = Get.put(LoginControllerImp());
    return  Scaffold(
      appBar: const CustomAppBar(),
      body: Container(
        color: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
        child: ListView(children: [
          //const LogoAuth(),
          const SizedBox(height: 20),
            CustomTextTitleAuth(text: "login1".tr),
          const SizedBox(height: 10),
            CustomTextBodyAuth(
              text:
                  "login2".trArgs()),
          const SizedBox(height: 15),
          CustonTextFormAuth(
            mycontroller: controller.phone,
            hinttext: "login4".trArgs(),
            iconData: Icons.phone_outlined,
            labeltext: "login3".trArgs(),
            // mycontroller: ,
          ),
          CustonTextFormAuth(
            mycontroller: controller.password,
            hinttext: "login6".trArgs(),
            iconData: Icons.lock_outline,
            labeltext: "login5".trArgs(),
            // mycontroller: ,
          ),
          InkWell(
            onTap: () {
              controller.goToForgetPassword();
            },
            child: Text(
              "login8".trArgs(),
              textAlign: TextAlign.right,
               style: const TextStyle(
              color: Colors.red, 
             ),
            ),
          ),
          CustomButtomAuth(
            text: "login7".trArgs(), 
            onPressed: () {
              controller.login();
            }),
          const SizedBox(height: 40),
          CustomTextSignUpOrSignIn(
            textone: "login9".trArgs(),
            texttwo: "login10".trArgs(),
            onTap: () {
              controller.goToSignUp();
            },
          )
        ]),
      ),
    );
  }
}