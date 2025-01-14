import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/custom_price.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:frontend/view/widget/home/driver/custom_order_driver_button.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_profilepic.dart';
import 'package:frontend/view/widget/home/shared/orders/custom_order_status_text.dart';
import 'package:get/get.dart';

class OrderDriverTile extends StatelessWidget {
  final OrdersModel ordersModel;
  final void Function()? onDetailsPressed;
  final bool showImage;
  final bool? showStatus;
  const OrderDriverTile(
      {super.key,
      required this.ordersModel,
      this.onDetailsPressed,
      required this.showImage,
      this.showStatus});

  @override
  Widget build(BuildContext context) {
    return Card(
        margin: const EdgeInsets.only(bottom: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 6,
        shadowColor: AppColor.shadowColor,
        clipBehavior: Clip.antiAlias,
        color: AppColor.tileColor,
        child: Stack(
          children: [
            Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //status
                        if (showStatus != null &&
                            showStatus! == true &&
                            showImage == false)
                          CustomOrderStatus(
                            status: ordersModel.status!,
                          ),
                        if ((showStatus == null || showStatus! == false) &&
                            showImage)
                          Row(
                            children: [
                              CustomProfilePicture(
                                image: ordersModel.userModel?.image,
                                name: "${ordersModel.userModel?.firstName}",
                                radius: 18,
                              ),
                              Container(
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  "${ordersModel.userModel?.firstName} ${ordersModel.userModel?.lastName}",
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              )
                            ],
                          ),
                        Row( 
                          children: [
                            const Icon(Icons.numbers),
                            Text(
                              "${ordersModel.id}",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        )
                      ],
                    ),
                    if (showStatus != null && showStatus! == true && showImage)
                      Row(
                        children: [
                          CustomProfilePicture(
                            image: ordersModel.userModel?.image,
                            name: "${ordersModel.userModel?.firstName}",
                            radius: 18,
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              "${ordersModel.userModel?.firstName} ${ordersModel.userModel?.lastName}",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          )
                        ],
                      ),
                    Container(
                      width: Get.width,
                      margin: const EdgeInsets.only(top: 15),
                      child: Row(
                        children: [
                          CustomPrice(
                              price: ordersModel.totalPrice!, isBold: true),
                          const SizedBox(
                            width: 5,
                          ),
                          Text("(${ordersModel.payMethod!.tr})",
                              style: Theme.of(context).textTheme.bodyMedium)
                        ],
                      ),
                    ),
                    if(ordersModel.locationModel != null)
                    Container(
                      width: Get.width,
                      margin: const EdgeInsets.only(top: 10),
                      child: Text(
                          "${ordersModel.locationModel?.city} ${ordersModel.locationModel?.street}",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: 14)),
                    ),
                    Container(
                      alignment: Alignment.bottomRight,
                      margin: const EdgeInsets.only(top: 10),
                      child: CustomOrderDriverButton(
                          text: "drv2".tr,
                          onPressed: onDetailsPressed,
                          color: AppColor.primaryColor,
                          width: 100,
                          padding: 15),
                    )
                  ],
                ))
          ],
        ));
  }
}


