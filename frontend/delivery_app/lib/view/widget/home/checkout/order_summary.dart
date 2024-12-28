import 'package:flutter/material.dart';
import 'package:frontend/controller/checkout_controller.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_container.dart';
import 'package:get/get.dart';

class OrderSummary extends GetView<CheckoutControllerImp>{
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomAccountContainer(
      child: Column(
        children: [
          //Subtotal
          ListTile(
            title: Text(
              "hp7".tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            subtitle: Text(
              "${controller.productsList.length} ${"hp35".tr}",
              style: Theme.of(context).textTheme.bodySmall,
            ),
            trailing: Text(
              "${controller.subtotal} ${"syp".tr}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          //Delivery fee
          ListTile(
            title: Text(
              "hp8".tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            trailing: Text(
              "${controller.deliveryFee} ${"syp".tr}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          const Divider(),
          //Total
          ListTile(
            title: Text(
              "hp9".tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            trailing: Text(
              "${controller.total} ${"syp".tr}",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          )
        ],
      ),
    );
  }
}