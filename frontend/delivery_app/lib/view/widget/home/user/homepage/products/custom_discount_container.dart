import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CustomDiscountContainer extends StatelessWidget {
  final String discountText;
  const CustomDiscountContainer({super.key, required this.discountText});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: AppColor.white, width: 1),
          gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColor.redColor,
                AppColor.primaryColor,
              ])),
      child: Center(
        child: Text(
          discountText.tr,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: 
              AppColor.white, 
              fontWeight: FontWeight.bold,
               fontSize: Directionality.of(context) == TextDirection.rtl ? 12: null),
        ),
      ),
    );
  }
}
