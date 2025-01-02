import 'package:flutter/material.dart';
import 'package:frontend/controller/checkout_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/acountpage/custom_account_container.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

class PaymentMethod extends StatelessWidget {
  const PaymentMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckoutControllerImp>(
      builder: (controller) => CustomAccountContainer(
        child: Column(
          children: [
            PaymentTile(
              title: "cash".tr,
              isActive: controller.paymentMethod == "cash",
              onChanged: (bool? value) {
                  controller.changePaymentMthod("cash");
                }, 
                icon: Icons.money_outlined,
            ),
            PaymentTile(
              title: "credit".tr,
              isActive: controller.paymentMethod == "creditcard",
              onChanged: (bool? value) {
                  controller.changePaymentMthod("creditcard");
                },
                icon: Icons.credit_card_rounded,
            )
          ],
        ),
      ),
    );
  }
}

class PaymentTile extends StatelessWidget {
  final String title;
  final bool isActive;
  final void Function(bool?) onChanged;
  final IconData icon;
  const PaymentTile({super.key, required this.title, required this.isActive, required this.onChanged, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.bold)),
      leading: Icon(
        icon,
        size: 30,
        color: AppColor.primaryColor,
      ),
      trailing: Checkbox(
        shape: const CircleBorder(),
        activeColor: AppColor.primaryColor,
        value: isActive,
        onChanged: onChanged
      ),
    );
  }
}
