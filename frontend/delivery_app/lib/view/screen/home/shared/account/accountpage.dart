import 'package:flutter/material.dart';
import 'package:frontend/controller/home/shared/account/accountpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/custom_button.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_account_appbar.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_account_container.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_profilepic.dart';
import 'package:frontend/view/widget/home/shared/acountpage/personalinfo.dart';
import 'package:frontend/view/widget/home/shared/acountpage/settings.dart';
import 'package:get/get.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    // SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    //   statusBarColor: AppColor.primaryColor,
    //   statusBarBrightness: Brightness.dark,
    // ));
    Get.put(AccountpageControllerImp());
    return GetBuilder<AccountpageControllerImp>(
      builder: (controller) {
        return CustomScrollView(slivers: [
          CustomAccountAppbar(
            customProfilePicture: CustomProfilePicture(
                image: controller.profilePicture,
                name: controller.firstName!,
                radius: 60,
              ),
          ),
          SliverList(
              delegate: SliverChildListDelegate([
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
                  Row(
                    children: [
                      const Icon(
                        Icons.settings,
                      ),
                      Text("acc7".tr,
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith()),
                    ],
                  ),
                  const CustomAccountContainer(
                    child: Settings(),
                  ),
                ],
              ),
            )
          ]))
        ]);
      }
    );
  }
}
