import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomAccountContainer extends StatelessWidget {
  final Widget child;
  const CustomAccountContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.all(5),
        margin: const EdgeInsets.only(top: 10, bottom: 30, left: 2, right: 2),
        decoration: BoxDecoration(
            color: AppColor.background,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withOpacity(0.4),
                offset: const Offset(0, 3),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ]),
        child: child);
  }
}
