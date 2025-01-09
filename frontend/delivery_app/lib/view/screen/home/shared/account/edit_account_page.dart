import 'package:flutter/material.dart';
import 'package:frontend/controller/home/shared/account/edit_account_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/core/shared/box_shadow.dart';
import 'package:frontend/core/shared/custom_button.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_account_appbar.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_account_edit_location.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_profilepic.dart';
import 'package:get/get.dart';

class EditAccountPage extends StatelessWidget {
  const EditAccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(EditAccountControllerImp());
    return Scaffold(
      backgroundColor: AppColor.background,
      body: GetBuilder<EditAccountControllerImp>(builder: (controller) {
        return CustomScrollView(
          slivers: [
            CustomAccountAppbar(
              customProfilePicture: Stack(
                children: [
                  //image
                  Center(
                    child: CustomProfilePicture(
                      image: controller.profilePicture,
                      name: controller.firstName!,
                      radius: 60,
                      onLongPress: () {
                        confirmDialog(
                            "Are you sure you want to delete your picture?", () {
                          controller.deleteProfilePicture();
                          Get.back();
                        });
                      },
                      imagefile: controller.imagefile,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: () {
                        controller.pickImage();
                      },
                      child: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                            color: AppColor.primaryColor,
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: [appBoxShadow()]),
                        child: const Icon(
                          Icons.add_a_photo_outlined,
                          size: 30,
                          color: AppColor.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Container(
                    margin: const EdgeInsets.only(top: 50),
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
              // Positioned(
              //   top: 0,
              //   left: 0,
              //   right: 0,
              //   child: AppBar(
              //       backgroundColor: Colors.transparent,
              //       foregroundColor: AppColor.white,
              //       centerTitle: true,
              //       title: Text("Edit Profile".tr),
              //       titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              //         color: AppColor.white
              //       )),
              // )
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
            boxShadow: [appBoxShadow()]),
        child: TextFormField(
          keyboardType: TextInputType.name,
          validator: valid,
          controller: mycontroller,
          decoration: InputDecoration(
            prefixIcon: Icon(
              icon,
              color: AppColor.gray,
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
