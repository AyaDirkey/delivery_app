import 'package:flutter/material.dart';
import 'package:frontend/controller/account/accountpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/view/widget/custom_button.dart';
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
        builder: (controller) => ListView(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    //appbar
                    Container(
                      height: Get.width / 2,
                      width: Get.width,
                      color: AppColor.background,
                      child: Image.asset(
                        AppImageAsset.accountTopbar2,
                        fit: BoxFit.cover,
                      ),
                    ),
                    // Positioned(
                    //   right: 0,
                    //   top: 0,
                    //   child: IconButton(
                    //     onPressed: (){
                    //       controller.goToEditAccountPage();
                    //     },
                    //       icon: Icon(
                    //       Icons.edit,
                    //       color: AppColor.white,
                    //       shadows: [
                    //         BoxShadow(
                    //           color: AppColor.black.withOpacity(0.4),
                    //           offset: const Offset(0, 1),
                    //           blurRadius: 3,
                    //           spreadRadius: 3,
                    //         )
                    //       ],
                    //       size: 30,
                    //     )
                    //   ),
                    // ),
                    Positioned(
                      top: Get.width / 5,
                      child: Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: AppColor.background,
                        ),
                        child: CustomProfilePicture(
                          image: controller.profilePicture,
                          name: controller.firstName!,
                          radius: 60,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //name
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
                            //phone
                            Text(
                              controller.phoneNumber!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: AppColor.lightGray),
                            ),
                            //Edit profile
                            Container(
                              margin: const EdgeInsets.only(top: 10),
                              width: 150,
                              child: CustomButton(
                                  text: "Edit Profile",
                                  onPressed: () {
                                    controller.goToEditAccountPage();
                                  },
                                  isDisabled: false),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      const CustomAccountContainer(
                        child: PersonalInfo(),
                      ),
                      Text("acc7".tr,
                          style: Theme.of(context).textTheme.bodyMedium),
                      const CustomAccountContainer(
                        child: Settings(),
                      ),
                    ],
                  ),
                )
              ],
            ));
  }
}
