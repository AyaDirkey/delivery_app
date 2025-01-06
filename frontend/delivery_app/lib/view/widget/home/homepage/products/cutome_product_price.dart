import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/custom_price.dart';

class CutomeProductPrice extends StatelessWidget {
  final double price;
  final double discount;
  final double fontSize;
  const CutomeProductPrice(
      {super.key,
      required this.price,
      required this.discount,
      required this.fontSize});

  @override
  Widget build(BuildContext context) {
    return discount != 0
        ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            CustomPrice(
              price: price,
              isBold: false,
              isCrossedLine: true,
            ),
            CustomPrice(
              price: (price * (100 - discount) / 100),
              isBold: true,
              priceColor: AppColor.primaryColor,
            ),
          ])
        : Container(
            margin: const EdgeInsets.only(top: 10),
            child: CustomPrice(
              price: price,
              isBold: true,
            ),
          );
  }
}
