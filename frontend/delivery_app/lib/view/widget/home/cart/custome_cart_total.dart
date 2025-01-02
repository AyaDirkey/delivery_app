import 'package:flutter/material.dart';
import 'package:frontend/controller/cartpage_controller.dart';
import 'package:frontend/view/widget/home/cart/custome_cart_price_container.dart';
import 'package:get/get.dart';

class CustomeCartTotal extends GetView<CartpageControllerImp> {
  final double subtotal;
  final double deliveryfee;
  final double total;
  const CustomeCartTotal({
    super.key,
    required this.subtotal,
    required this.deliveryfee,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomeCartPriceContainer(
            title: 'subtotal'.tr,
            price: '$subtotal ${"syp".tr}',
            isBold: false,
          ),
          CustomeCartPriceContainer(
            title: 'deliveryfee'.tr,
            price: '$deliveryfee ${"syp".tr}',
            isBold: false,
          ),
          const Divider(),
          CustomeCartPriceContainer(
            title: 'total'.tr,
            price: '$total ${"syp".tr}',
            isBold: true,
          ),
        ],
      ),
    );
  }
}
