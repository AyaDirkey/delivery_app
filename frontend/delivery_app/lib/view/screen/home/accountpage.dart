import 'package:flutter/material.dart';
import 'package:frontend/controller/accountpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/homepage/acountpage/custom_profilepic.dart';
import 'package:frontend/view/widget/home/homepage/acountpage/personalinfo.dart';
import 'package:frontend/view/widget/home/homepage/acountpage/settings.dart';
import 'package:get/get.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AccountpageControllerImp());
    return Scaffold(
        backgroundColor: AppColor.background,
        body: GetBuilder<AccountpageControllerImp>(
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
                              onPressed: (){}, 
                                icon:  const Icon(
                                Icons.edit,
                                color: AppColor.primaryColor,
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
                      Container(
                        padding: const EdgeInsets.all(5),
                        margin: const EdgeInsets.only(top: 30, bottom: 30),
                        decoration: BoxDecoration(
                            color: AppColor.darkGray2,
                            borderRadius: BorderRadius.circular(10)),
                        child: const PersonalInfo(),
                    ),
                    Text(
                      "Settings",
                      style: Theme.of(context).textTheme.bodyMedium
                    ),
                    Container(
                        padding: const EdgeInsets.all(5),
                        margin: const EdgeInsets.only(top: 10, bottom: 30),
                        decoration: BoxDecoration(
                            color: AppColor.darkGray2,
                            borderRadius: BorderRadius.circular(10)),
                        child: const Settings()
                    ),
                  ],
                ),
              )));
  }
}
