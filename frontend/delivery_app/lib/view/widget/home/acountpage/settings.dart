import 'package:flutter/material.dart';
import 'package:frontend/controller/account/accountpage_controller.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_tile.dart';
import 'package:get/get.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AccountpageControllerImp>(
      builder: (controller) => Column(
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
                iconSize: 30,
              ),
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: (){
                      controller.goToLanguagePage();
                    }
                  )
                )
              )
            ],
          ),
          const Divider(),
          //logout
          Stack(
            children: [
              CustomAccountTile(
                title: 'acc8'.tr,
                leading: Icons.logout,
                trailing: const Text(""),
                iconSize: 30,
              ),
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: (){
                      confirmDialog("acc10", (){controller.logout();});
                    }
                  )
                )
              )
            ],
          ),
        ],
      ),
    );
  }
}
