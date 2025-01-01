import 'package:flutter/material.dart';
import 'package:frontend/controller/accountpage_controller.dart';
import 'package:frontend/core/functions/warning_dialog.dart';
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
              CustomAccountTile(
                title: 'hp33'.tr,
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
          Stack(
            children: [
              CustomAccountTile(
                title: 'hp39'.tr,
                leading: Icons.logout,
                trailing: const Text(""),
                iconSize: 30,
              ),
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: (){
                      confirmDialog("hp47", (){controller.logout();});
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
