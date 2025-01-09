import 'package:flutter/material.dart';
import 'package:frontend/controller/home/shared/account/accountpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_account_tile.dart';
import 'package:get/get.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AccountpageControllerImp>(
      builder: (controller) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Stack(
            children: [
              //language
              CustomAccountTile(
                title: 'acc5'.tr,
                leading: Icons.language,
                trailing: Text(
                  controller.getLang(),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
              Positioned.fill(
                  child: Material(
                      color: Colors.transparent,
                      child: InkWell(onTap: () {
                        controller.goToLanguagePage();
                      })))
            ],
          ),
          const Divider(),
          //logout
          Stack(
            children: [
              CustomAccountTile(
                title: 'acc8'.tr,
                leading: Icons.logout,
                trailing: null,
                color: AppColor.primaryColor
              ),
              Positioned.fill(
                  child: Material(
                      color: Colors.transparent,
                      child: InkWell(onTap: () {
                        confirmDialog("acc10", () {
                          controller.logout();
                        });
                      })))
            ],
          ),
        ],
      ),
    );
  }
}
