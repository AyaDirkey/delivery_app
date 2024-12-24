import 'package:flutter/material.dart';
import 'package:frontend/controller/accountpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/homepage/acountpage/custom_profilepic.dart';
import 'package:frontend/view/widget/home/homepage/acountpage/custom_setting_tile.dart';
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
                      CustomProfilePicture(
                        image: controller.profilePicture == null
                            ? ""
                            : controller.profilePicture!,
                        name: controller.firstName!,
                        radius: 60,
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
                        margin: const EdgeInsets.only(top: 30),
                        decoration: BoxDecoration(
                            color: AppColor.darkGray2,
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          children: [
                            //email tile
                            CustomSettingTile(
                              title: 'login11'.tr,
                              leading: Icons.email_outlined,
                              trailing: Text(
                                controller.email!,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              iconSize: 30,
                            ),
                            const Divider(),
                            CustomSettingTile(
                              title: 'Location'.tr,
                              leading: Icons.location_on,
                              trailing: IconButton(
                                icon: Icon(
                                  controller.isLocationExpanded!
                                      ? Icons.arrow_drop_up
                                      : Icons.arrow_drop_down,
                                  color: AppColor.gray,
                                  size: 30,
                                ),
                                onPressed: () {
                                  controller.changeLocationExpanded();
                                },
                              ),
                              iconSize: 30,
                            ),

                            AnimatedSize(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                              child: controller.isLocationExpanded!
                                  ? Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Column(
                                        children: [
                                          CustomSettingTile(
                                            title: 'City'.tr,
                                            leading: Icons.circle,
                                            trailing: Text(
                                              "no provided city",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      color: AppColor.lightGray,
                                                      fontStyle:
                                                          FontStyle.italic),
                                            ),
                                            iconSize: 10,
                                          ),
                                          CustomSettingTile(
                                            title: 'Street'.tr,
                                            leading: Icons.circle,
                                            trailing: Text(
                                              "no provided street",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      color: AppColor.lightGray,
                                                      fontStyle:
                                                          FontStyle.italic),
                                            ),
                                            iconSize: 10,
                                          ),
                                        ],
                                      ),
                                    )
                                  : const SizedBox.shrink(),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                )));
  }
}
