import 'package:flutter/material.dart';
import 'package:frontend/controller/checkout_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:frontend/view/widget/home/checkout/order_details.dart';
import 'package:frontend/view/widget/home/checkout/order_summary.dart';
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
                    "hp20".tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const OrderDetails(),
                  //Payment Method
                  Text(
                    "hp21".tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const PaymentMethod(),
                  Text(
                    "hp22".tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const OrderSummary(),
                  CustomButton(
                    text: "hp23".tr, 
                    onPressed: (){
                      controller.order();
                    }, 
                    isDisabled: false
                    // controller.location == null
                  )
                ],
              ))),
    );
  }
}
