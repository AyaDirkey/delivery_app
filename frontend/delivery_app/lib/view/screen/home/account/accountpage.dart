import 'package:flutter/material.dart';
import 'package:frontend/controller/accountpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_container.dart';
import 'package:frontend/view/widget/home/acountpage/custom_profilepic.dart';
import 'package:frontend/view/widget/home/acountpage/personalinfo.dart';
import 'package:frontend/view/widget/home/acountpage/settings.dart';
import 'package:get/get.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AccountpageControllerImp());
    return GetBuilder<AccountpageControllerImp>(
            builder: (controller) => Container(
                  padding: const EdgeInsets.all(15),
                  child: ListView(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Positioned(
                            right: 0,
                            top: 0,
                            child: IconButton(
                              onPressed: (){
                                controller.goToEditAccountPage();
                              }, 
                                icon: Icon(
                                Icons.edit,
                                color: AppColor.primaryColor,
                                shadows: [
                                  BoxShadow(
                                    color: AppColor.black.withOpacity(0.4),
                                    offset: const Offset(0, 1),
                                    blurRadius: 3,
                                    spreadRadius: 3,
                                  )
                                ],
                                size: 30,
                              )
                            ),
                          ),
                          CustomProfilePicture(
                            image: controller.profilePicture == null
                                ? ""
                                : controller.profilePicture!,
                            name: controller.firstName!,
                            radius: 60,
                          ),
                        ],
                      ),
                      Container(
                        alignment: Alignment.center,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "${controller.firstName} ${controller.lastName}",
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontSize: 30),
                            ),
                            Text(
                              controller.phoneNumber!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: AppColor.lightGray),
                            )
                          ],
                        ),
                      ),
                    const SizedBox(height: 20,),
                    const CustomAccountContainer(child: PersonalInfo(),),
                    Text(
                      "acc7".tr,
                      style: Theme.of(context).textTheme.bodyMedium
                    ),
                    const CustomAccountContainer(child: Settings(),)
                  ],
                ),
              ));
  }
}
