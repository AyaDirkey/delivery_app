import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CutomeProductPrice extends StatelessWidget {
  final double price;
  final double discount;
  final double fontSize;
  const CutomeProductPrice(
      {super.key, required this.price, required this.discount, required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return discount != 0
      ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            "${price.round()} ${"syp".tr}",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: fontSize,
                decoration: TextDecoration.lineThrough,
                decorationColor: AppColor.gray,
                decorationThickness: 2),
          ),
          Text(
            "${(price * (1 - discount)).round()} ${"syp".tr}",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: fontSize,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                ),
          ),
        ])
      : Container(
          margin: const EdgeInsets.only(top: 10),
          child: Text(
            "${price.round()} ${"syp".tr}",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: fontSize,
            ),
          ),
        );
  }
}
