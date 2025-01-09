import 'package:flutter/material.dart';
import 'package:frontend/core/shared/custom_price.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_account_container.dart';
import 'package:get/get.dart';

class OrderSummary extends StatelessWidget {
  final double subtotal;
  final double deliveryfree;
  final double total;
  final int productsCount;
  const OrderSummary({
    super.key,
    required this.subtotal,
    required this.deliveryfree,
    required this.total,
    required this.productsCount,
  });

  @override
  Widget build(BuildContext context) {
    return CustomAccountContainer(
      child: Column(
        children: [
          //Subtotal
          ListTile(
            title: Text(
              "subtotal".tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            subtitle: Text(
              "$productsCount ${"check15".tr}",
              style: Theme.of(context).textTheme.bodySmall,
            ),
            trailing: CustomPrice(
              price: subtotal, 
              isBold: false,
            ),
          ),
          //Delivery fee
          ListTile(
            title: Text(
              "deliveryfee".tr,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            trailing: CustomPrice(
              price: deliveryfree, 
              isBold: false,
            ),
          ),
          const Divider(),
          //Total
          ListTile(
            title: Text(
              "total".tr,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            trailing: CustomPrice(
              price: total, 
              isBold: true,
            )
           
          )
        ],
      ),
    );
  }
}
