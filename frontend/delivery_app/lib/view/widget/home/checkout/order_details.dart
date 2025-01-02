import 'package:flutter/material.dart';
import 'package:frontend/controller/checkout_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_container.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_tile.dart';
import 'package:get/get.dart';

class OrderDetails extends StatelessWidget {
  const OrderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckoutControllerImp>(
      builder: (controller) {
        return CustomAccountContainer(
            child: Column(
          children: [
            CustomAccountTile(
              title: 'check6'.tr,
              leading: Icons.account_circle,
              trailing: Text(
                "${controller.name}",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              iconSize: 30,
            ),
            CustomAccountTile(
              title: 'check7'.tr,
              leading: Icons.phone_android,
              trailing: Text(
                "${controller.phone}",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              iconSize: 30,
            ),
            Stack(
              children: [
                ListTile(
                  title: Row(
                    children: [
                      Text("hp9".tr,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        padding: const EdgeInsets.all(2),
                        color: AppColor.primaryColor,
                        child: Text(
                          "check16".tr,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColor.white
                          ),
                        )
                      )
                    ],
                  ),
                  leading: const Icon(
                    Icons.location_on,
                    color: AppColor.primaryColor,
                    size: 30,
                  ),
                  subtitle: controller.location != null
                  ? Text(
                    "${controller.location!.city}, ${controller.location!.street}",
                    style: Theme.of(context).textTheme.bodySmall,
                  ): null,
                  trailing: const Icon(Icons.arrow_forward_ios_rounded),
                ),
                Positioned.fill(
                    child: Material(
                        color: Colors.transparent, 
                        child: InkWell(onTap: () {
                          controller.goToLocationPage();
                        })))
              ],
            )
          ],
        ));
      }
    );
  }
}
