import 'package:flutter/material.dart';
import 'package:frontend/controller/orders/order_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/orders/order_details_appbar.dart';
import 'package:get/get.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrderDetailsControllerImp());
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: const OrderDetailsAppbar(),
      body: GetBuilder<OrderDetailsControllerImp>(
        builder: (controller) =>
        Container(
          padding: const EdgeInsets.all(15),
        )
      ),
    );
  }
}