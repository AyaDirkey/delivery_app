import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:get/get.dart';

class CustomOrderTile extends StatelessWidget {
  final OrdersModel orderModel;
  final void Function()? onTap;
  const CustomOrderTile(
    {super.key, 
    required this.orderModel, 
    required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColor.background,
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.4),
              offset: const Offset(0, 2),
              blurRadius: 5,
              spreadRadius: 2,
            )
          ]),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      Text(
                        "${orderModel.status?.tr} ",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: orderModel.status == "delivering"
                                ? AppColor.blueColor
                                : orderModel.status == "pending"
                                    ? AppColor.primaryColor
                                    : orderModel.status == "delivered"
                                        ? AppColor.greenColor
                                        : null,
                            fontWeight: FontWeight.bold),
                      ),
                      Visibility(
                        visible: orderModel.status == "delivered",
                        child: const Icon(
                          Icons.check_circle_outline,
                          color: AppColor.greenColor,
                          size: 20,
                        )
                      ),
                      Visibility(
                        visible: orderModel.status == "delivering",
                        child: const Icon(
                          Icons.delivery_dining_sharp,
                          color: AppColor.blueColor,
                          size: 20,
                        )
                      ),
                    ],
                  ),
                ),
                CustomOrderTileColumn(
                  icon: Icons.date_range,
                  title: orderModel.status == "delivered"
                  ? "orders4".tr
                  : "orders3".tr,
                  subtitile: "Feb 16, 2025",
                  isBodySmall: false,
                ),
                Container(
                  margin: const EdgeInsets.only(top: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomOrderTileColumn(
                          icon: Icons.numbers,
                          title: "orders5".tr,
                          subtitile: "${orderModel.id}",
                          isBodySmall: false,
                        ),
                      ),
                      Expanded(
                        child: CustomOrderTileColumn(
                          icon: Icons.money,
                          title: "${"orders6".tr} (${orderModel.payMethod?.tr})",
                          subtitile: "${orderModel.totalPrice} ${"syp".tr}",
                          isBodySmall: false,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                CustomOrderTileColumn(
                  icon: Icons.location_on_outlined,
                  title: "orders7".tr,
                  subtitile:
                      "${orderModel.locationModel!.city}, ${orderModel.locationModel!.street}",
                  isBodySmall: true,
                )
              ],
            ),
          ),
          Positioned.fill(
              child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
            ),
          )),
        ],
      ),
    );
  }
}

class CustomOrderTileColumn extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitile;
  final bool isBodySmall;
  const CustomOrderTileColumn(
      {super.key,
      required this.icon,
      required this.title,
      required this.subtitile,
      required this.isBodySmall});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: AppColor.lightGray,
              size: 15,
            ),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColor.lightGray,
                  ),
            ),
          ],
        ),
        Text(subtitile,
            style: isBodySmall
                ? Theme.of(context).textTheme.bodySmall
                : Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 15)),
      ],
    );
  }
}
