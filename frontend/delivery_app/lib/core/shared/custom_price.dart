import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/get_price.dart';
import 'package:get/get.dart';

class CustomPrice extends StatelessWidget {
  final double price;
  final bool isBold;
  final Color? priceColor;
  final bool? isCrossedLine;
  const CustomPrice(
      {super.key,
      required this.price,
      required this.isBold,
      this.priceColor,
      this.isCrossedLine});

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            getPriceString(price),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: isBold ? FontWeight.bold : null,
                color: priceColor,
                decoration: isCrossedLine != null && isCrossedLine!
                    ? TextDecoration.lineThrough
                    : null,
                decorationColor: AppColor.gray,
                decorationThickness: 2),
            textAlign: TextAlign.end,
          ),
          const SizedBox(width: 2),
          Text(
            "syp".tr,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: isBold ? FontWeight.w900 : FontWeight.bold,
                color: isCrossedLine != null && isCrossedLine! ? null:
                 AppColor.primaryColor),
          ),
        ]);
  }
}
