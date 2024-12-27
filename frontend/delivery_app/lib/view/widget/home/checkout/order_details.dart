import 'package:flutter/material.dart';
import 'package:frontend/controller/checkout_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_container.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_tile.dart';
import 'package:get/get.dart';

class OrderDetails extends GetView<CheckoutControllerImp> {
  const OrderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomAccountContainer(
        child: Column(
      children: [
        CustomAccountTile(
          title: 'Name',
          leading: Icons.account_circle,
          trailing: Text(
            "${controller.name}",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          iconSize: 30,
        ),
        CustomAccountTile(
          title: 'Phone',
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
              title: Text("Location",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              leading: const Icon(
                Icons.location_on,
                color: AppColor.primaryColor,
                size: 30,
              ),
              subtitle: Text(
                "${controller.city} ${controller.street}",
                style: Theme.of(context).textTheme.bodySmall,
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
            ),
            Positioned.fill(
                child: Material(
                    color: Colors.transparent, child: InkWell(onTap: () {})))
          ],
        )
      ],
    ));
  }
}
