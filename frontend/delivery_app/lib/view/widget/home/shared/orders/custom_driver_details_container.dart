import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/box_shadow.dart';
import 'package:frontend/core/shared/custom_price.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:frontend/view/widget/home/driver/custom_order_driver_button.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_profilepic.dart';
import 'package:frontend/view/widget/home/shared/orders/custom_order_status_text.dart';
import 'package:get/get.dart';

class CustomDriverDetailsContainer extends StatelessWidget {
  final OrdersModel orderModel;
  final void Function()? onPressedCallButton;
  final void Function()? onPressedMessageButton;
  const CustomDriverDetailsContainer(
      {super.key,
      required this.orderModel,
      this.onPressedCallButton,
      this.onPressedMessageButton});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: AppColor.tileColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [appBoxShadow()]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.numbers),
              Text(
                "${orderModel.id}",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
          Row(
            children: [
              Row(
                children: [
                  Text(
                    "${"orders9".tr} ",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  CustomOrderStatus(status: orderModel.status!),
                ],
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${"orders6".tr}: ",
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              CustomPrice(
                price: orderModel.totalPrice!,
                isBold: true,
              ),
            ],
          ),
          if (orderModel.locationModel != null)
            Container(
              width: Get.width,
              margin: const EdgeInsets.only(top: 10),
              child: Text(
                  "${orderModel.locationModel?.city} ${orderModel.locationModel?.street}",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontSize: 14)),
            ),
          Container(
            margin: const EdgeInsets.only(top: 15),
            width: Get.width,
            child: CustomOrderDriverButton(
              text: "see driver details",
              color: AppColor.primaryColor,
              width: 100,
              padding: 10,
              onPressed: () {
                showModalBottomSheet(
                    isScrollControlled: true,
                    backgroundColor: AppColor.tileColor,
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    context: context,
                    builder: (context) {
                      return Container(
                        padding: const EdgeInsets.all(15),
                        width: Get.width,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomProfilePicture(
                                image: orderModel.driver?.image,
                                name: "${orderModel.driver?.firstName}",
                                radius: 50),
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 15),
                              child: Text(
                                "${orderModel.driver?.firstName} ${orderModel.driver?.lastName}",
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 15),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  CustomDriverDetailsButtons(
                                      text: "Call",
                                      icon: Icons.call_rounded,
                                      onPressed: orderModel.status == "3"
                                          ? null
                                          : onPressedCallButton),
                                  CustomDriverDetailsButtons(
                                      text: "Message",
                                      icon: Icons.message,
                                      onPressed: onPressedMessageButton),
                                  CustomDriverDetailsButtons(
                                      text: "Cancel",
                                      icon: Icons.cancel_outlined,
                                      onPressed: () {
                                        Get.back();
                                      }),
                                ],
                              ),
                            )
                          ],
                        ),
                      );
                    });
              },
            ),
          )
        ],
      ),
    );
  }
}

class CustomDriverDetailsButtons extends StatelessWidget {
  final String text;
  final IconData icon;
  final void Function()? onPressed;
  const CustomDriverDetailsButtons(
      {super.key, required this.text, required this.icon, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
              color: AppColor.tileColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [appBoxShadow()]),
          child: IconButton(onPressed: onPressed, icon: Icon(icon)),
        ),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall,
        )
      ],
    );
  }
}
