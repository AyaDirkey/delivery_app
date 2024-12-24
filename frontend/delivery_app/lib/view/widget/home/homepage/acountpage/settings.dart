import 'package:flutter/material.dart';
import 'package:frontend/controller/accountpage_controller.dart';
import 'package:frontend/view/widget/home/homepage/acountpage/custom_setting_tile.dart';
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
              CustomSettingTile(
                title: 'Languages'.tr,
                leading: Icons.language,
                trailing: Text(
                  "English",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                iconSize: 30,
              ),
              Positioned.fill(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: (){}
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
