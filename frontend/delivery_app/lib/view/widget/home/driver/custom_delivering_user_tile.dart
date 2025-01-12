import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/box_shadow.dart';
import 'package:frontend/core/shared/custom_button.dart';
import 'package:frontend/core/shared/custom_price.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_profilepic.dart';
import 'package:get/get.dart';

class CustomDeliveringUserTile extends StatelessWidget {
  final OrdersModel orderModel;
  final void Function()? onPressedCallButton;
  final void Function()? onPressedArriveButton;
  const CustomDeliveringUserTile(
      {super.key,
      required this.orderModel,
      this.onPressedCallButton,
      this.onPressedArriveButton});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: AppColor.tileColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [appBoxShadow()]),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.topCenter,
                child: CustomProfilePicture(
                    image: orderModel.userModel?.image,
                    name: "${orderModel.userModel?.firstName}",
                    radius: 40),
              ),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${orderModel.userModel?.firstName} ${orderModel.userModel?.lastName}",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      Text(
                        "${orderModel.locationModel?.city}, ${orderModel.locationModel?.street}",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Total price: ",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            CustomPrice(
                              price: orderModel.totalPrice!,
                              isBold: true,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: CustomButton(
                    text: orderModel.status == "1" ? "arrived".tr : "order_status3".tr, 
                    onPressed: onPressedArriveButton,
                    isDisabled:  orderModel.status == "3",
                    padding: 10,
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                SizedBox(
                  width: 70,
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20 - 10),
                        color: AppColor.tileColor,
                        boxShadow: [appBoxShadow()]),
                    child: IconButton(
                        color: AppColor.primaryColor,
                        iconSize: 30,
                        onPressed: onPressedCallButton,
                        icon: const Icon(Icons.call)),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
