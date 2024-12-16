import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CutomeProductPrice extends StatelessWidget {
  final double price;
  final double discount;
  const CutomeProductPrice(
      {super.key, required this.price, required this.discount});

  @override
  Widget build(BuildContext context) {
    return discount != 0
      ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(
            "${price.round()} SYP",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 16,
                decoration: TextDecoration.lineThrough,
                decorationColor: AppColor.gray,
                decorationThickness: 2),
          ),
          Text(
            "${(price * discount).round()} SYP",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                ),
          ),
        ])
      : Container(
          margin: const EdgeInsets.only(top: 10),
          child: Text(
            "${price.round()} SYP",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        );
  }
}
