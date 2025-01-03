import 'package:flutter/material.dart';
import 'package:frontend/controller/account/accountpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_tile.dart';
import 'package:get/get.dart';

class PersonalInfo extends StatelessWidget {
  const PersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AccountpageControllerImp>(
      builder: (controller) => Column(
        children: [
          //email tile
          CustomAccountTile(
            title: 'acc9'.tr,
            leading: Icons.email_outlined,
            trailing: Text(
              controller.email!,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            iconSize: 30,
          ),
          const Divider(),
          //location
          CustomAccountTile(
            title: 'hp9'.tr,
            leading: Icons.location_on,
            trailing: IconButton(
              icon: Icon(
                controller.isLocationExpanded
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
            child: controller.isLocationExpanded
                ? Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        //city
                        ListTile(
                          title: Text('acc1'.tr,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          leading: const Icon(
                            Icons.circle,
                            color: AppColor.primaryColor,
                            size: 10,
                          ),
                          subtitle: Text(
                            controller.locationModel == null ||
                                    controller.locationModel!.city == null
                                ? "acc3".tr
                                : "${controller.locationModel!.city}",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: AppColor.lightGray,
                                    fontStyle: controller.locationModel ==
                                                null ||
                                            controller.locationModel!.city ==
                                                null
                                        ? FontStyle.italic
                                        : null),
                          ),
                        ),
                        //street
                        ListTile(
                          title: Text('acc2'.tr,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          leading: const Icon(
                            Icons.circle,
                            color: AppColor.primaryColor,
                            size: 10,
                          ),
                          subtitle: Text(
                            controller.locationModel == null ||
                                    controller.locationModel!.street == null
                                ? "acc4".tr
                                : "${controller.locationModel!.street}",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: AppColor.lightGray,
                                    fontStyle: controller.locationModel ==
                                                null ||
                                            controller.locationModel!.street ==
                                                null
                                        ? FontStyle.italic
                                        : null),
                          ),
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
