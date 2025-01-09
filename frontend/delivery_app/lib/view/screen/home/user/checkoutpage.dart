import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/checkout_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/custom_button.dart';
import 'package:frontend/view/widget/home/user/checkout/order_details.dart';
import 'package:frontend/view/widget/home/user/checkout/order_summary.dart';
import 'package:frontend/view/widget/home/user/checkout/payment_method.dart';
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
          foregroundColor: AppColor.gray,
          centerTitle: true,
          title: Text("check1".tr),
          titleTextStyle: Theme.of(context).textTheme.titleLarge),
      body: GetBuilder<CheckoutControllerImp>(
          builder: (controller) => ListView(
                padding: const EdgeInsets.all(15),
                children: [
                  //Order Details
                  Text(
                    "check2".tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const OrderDetails(),
                  //Payment Method
                  Text(
                    "check3".tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const PaymentMethod(),
                  Text(
                    "check4".tr,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  OrderSummary(
                    subtotal: controller.subtotal!,
                    deliveryfree: controller.deliveryFee!,
                    total: controller.total!,
                    productsCount: controller.productsList.length,
                  ),
                  CustomButton(
                      text: "check5".tr,
                      onPressed: () {
                        controller.order();
                      },
                      isDisabled: controller.location == null)
                ],
              )),
    );
  }
}
