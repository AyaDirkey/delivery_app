import 'package:flutter/material.dart';
import 'package:frontend/controller/accountpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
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
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        CustomSettingTile(
                          title: 'City'.tr,
                          leading: Icons.circle,
                          trailing: Text(
                            controller.city == null
                                ? "no provided city"
                                : controller.city!,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: AppColor.lightGray,
                                    fontStyle: controller.city == null
                                        ? FontStyle.italic
                                        : null),
                          ),
                          iconSize: 10,
                        ),
                        CustomSettingTile(
                          title: 'Street'.tr,
                          leading: Icons.circle,
                          trailing: Text(
                            controller.city == null
                                ? "no provided street"
                                : controller.city!,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: AppColor.lightGray,
                                    fontStyle: controller.city == null
                                        ? FontStyle.italic
                                        : null),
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
    );
  }
}
