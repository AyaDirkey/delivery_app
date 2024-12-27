import 'package:flutter/material.dart';
import 'package:frontend/controller/checkout_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/checkout/order_details.dart';
import 'package:frontend/view/widget/home/checkout/payment_method.dart';
import 'package:get/get.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CheckoutControllerImp());
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
          backgroundColor: AppColor.background,
          foregroundColor: AppColor.primaryColor,
          centerTitle: true,
          title: Text("hp19".tr),
          titleTextStyle: Theme.of(context).textTheme.titleLarge),
      body: GetBuilder<CheckoutControllerImp>(
          builder: (controller) => Container(
              padding: const EdgeInsets.all(15),
              child: ListView(
                children: [
                  //Order Details
                  Text(
                    "Order Details",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const OrderDetails(),
                  //Payment Method
                  Text(
                    "How would you like to pay?",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const PaymentMethod()
                ],
              ))),
    );
  }
}
