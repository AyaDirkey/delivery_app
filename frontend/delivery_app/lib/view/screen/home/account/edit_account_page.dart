import 'package:flutter/material.dart';
import 'package:frontend/controller/account/edit_account_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_edit_location.dart';

import 'package:frontend/view/widget/home/acountpage/custom_profilepic.dart';
import 'package:get/get.dart';

class EditAccountPage extends StatelessWidget {
  const EditAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(EditAccountControllerImp());
    return Scaffold(
      backgroundColor: AppColor.background,
      body: GetBuilder<EditAccountControllerImp>(builder: (controller) {
        return Stack(
          children: [
            ListView(
              children: [
                
                Center(
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      Container(
                        height: Get.width / 2,
                        width: Get.width,
                        color: AppColor.background,
                        child: Image.asset(
                          AppImageAsset.accountTopbar2,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: Get.width / 5,
                        child: Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: AppColor.background,
                          ),
                          child: Stack(
                            children: [
                              //image
                              CustomProfilePicture(
                                image: controller.profilePicture,
                                name: controller.firstName!,
                                radius: 60,
                                imagefile: controller.imagefile,
                              ),
                              Positioned(
                                bottom: 10,
                                right: 10,
                                child: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                      color: AppColor.primaryColor,
                                      borderRadius: BorderRadius.circular(50),
                                      boxShadow: [
                                        BoxShadow(
                                          color:
                                              AppColor.black.withOpacity(0.4),
                                          offset: const Offset(0, 3),
                                          blurRadius: 4,
                                          spreadRadius: 1,
                                        ),
                                      ]),
                                  child: IconButton(
                                    onPressed: () {
                                      controller.pickImage();
                                    },
                                    icon: const Icon(
                                      Icons.add_a_photo_outlined,
                                      size: 20,
                                      color: AppColor.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 60,
                ),
                Container(
                  padding: const EdgeInsets.all(15),
                  child: Form(
                    key: controller.formsate,
                    child: Column(
                      children: [
                        //first name
                        CustomEditAccoutTextField(
                          valid: (val) {
                            return validInput(val!, 2, 30, "name");
                          },
                          labelText: "signup8".tr,
                          hintText: "signup9".tr,
                          mycontroller: controller.firstNameController!,
                          icon: Icons.account_circle,
                        ),
                        //last name
                        CustomEditAccoutTextField(
                          valid: (val) {
                            return validInput(val!, 2, 30, "name");
                          },
                          labelText: "signup10".tr,
                          hintText: "signup11".tr,
                          mycontroller: controller.lastNameController!,
                          icon: Icons.account_circle,
                        ),
                        //location
                        const CustomAccountEditLocation(),
                        //save changes
                        SizedBox(
                          width: Get.width,
                          child: CustomButton(
                              text: 'Save Changes',
                              onPressed: () {
                                controller.updateProfile();
                              },
                              isDisabled: false),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: AppBar(
                  backgroundColor: AppColor.transparentdark,
                  foregroundColor: AppColor.black,
                  centerTitle: true,
                  title: Text("Edit Profile".tr),
                  titleTextStyle: Theme.of(context).textTheme.titleLarge),
            )
          ],
        );
      }),
    );
  }
}

class CustomEditAccoutTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final TextEditingController mycontroller;
  final IconData icon;
  final String? Function(String?)? valid;
  const CustomEditAccoutTextField(
      {super.key,
      required this.labelText,
      required this.hintText,
      required this.mycontroller,
      required this.icon,
      this.valid});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(bottom: 30),
        decoration: BoxDecoration(
            color: AppColor.background, // Background color of the TextFormField
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withOpacity(0.3), // Shadow color
                spreadRadius: 2,
                blurRadius: 2,
                offset: const Offset(0, 2),
              )
            ]),
        child: TextFormField(
          keyboardType: TextInputType.name,
          validator: valid,
          controller: mycontroller,
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: AppColor.primaryColor,
            ),
            suffixIcon: const Icon(
              Icons.edit,
              color: AppColor.lightGray,
            ),
            filled: true,
            fillColor: Colors.transparent,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            contentPadding:
                const EdgeInsets.symmetric(vertical: 5, horizontal: 30),
            label: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                color: AppColor.background,
                child: Text(
                  labelText,
                  style: Theme.of(context).textTheme.bodyMedium,
                )),
            hintText: hintText,
            hintStyle: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColor.lightGray2),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
            // border: OutlineInputBorder(
            //   borderRadius: BorderRadius.circular(10),
            // ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: AppColor.primaryColor),
            ),
          ),
          cursorColor: AppColor.primaryColor,
        ));
  }
}
