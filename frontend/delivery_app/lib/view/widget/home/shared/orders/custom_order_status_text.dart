import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CustomOrderStatus extends StatelessWidget {
  final String status;
  const CustomOrderStatus({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          "order_status$status".tr,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: status == "1"
                  ? AppColor.blueColor
                  : status == "0"
                      ? AppColor.primaryColor
                      : status == "2" || status == "3"
                          ? AppColor.greenColor
                          : null,
              fontWeight: FontWeight.bold),
        ),
        Visibility(
            visible: status == "2" || status == "3",
            child: const Icon(
              Icons.check_circle_outline,
              color: AppColor.greenColor,
              size: 20,
            )),
        Visibility(
            visible: status == "1",
            child: const Icon(
              Icons.delivery_dining_sharp,
              color: AppColor.blueColor,
              size: 20,
            )),
      ],
    );
  }
}