import 'package:flutter/material.dart';
import 'package:frontend/controller/account/edit_account_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_container.dart';
import 'package:get/get.dart';

class CustomAccountEditLocation extends StatelessWidget {
  const CustomAccountEditLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EditAccountControllerImp>(builder: (controller) {
      return CustomAccountContainer(
          child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                            margin: const EdgeInsets.symmetric(horizontal: 7),
                            child: const Icon(
                              Icons.location_on,
                              color: AppColor.primaryColor,
                            )),
                        Text(
                          "hp9".tr,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                    //changelocation button
                    Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(5),
                        child: const Icon(
                          Icons.edit,
                          color: AppColor.lightGray,
                        ))
                  ],
                ),
              ),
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
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColor.lightGray,
                      fontStyle: controller.locationModel == null ||
                              controller.locationModel!.city == null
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
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColor.lightGray,
                      fontStyle: controller.locationModel == null ||
                              controller.locationModel!.street == null
                          ? FontStyle.italic
                          : null),
                ),
              ),
            ],
          ),
          Positioned.fill(
              child: Material(
                  color: Colors.transparent,
                  child: InkWell(onTap: () {
                    controller.goToLocationPage();
                  })))
        ],
      ));
    });
  }
}
