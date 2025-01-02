import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:get/get.dart';

class CustomOrderTile extends StatelessWidget {
  final OrdersModel orderModel;
  const CustomOrderTile({super.key, required this.orderModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //order's id
          Container(
            margin: const EdgeInsets.only(bottom: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Order's ID: ${orderModel.id}",
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Text(
                  "${orderModel.status}",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: orderModel.status == "delivering"
                          ? AppColor.primaryColor
                          : orderModel.status == "pending"
                              ? AppColor.yellowColor
                              : orderModel.status == "delivered"
                                  ? AppColor.greenColor
                                  : null,
                      fontWeight: FontWeight.w900),
                ),
              ],
            ),
          ),
          Row(
            children: [
              Text(
                "Estimated delivery: ",
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColor.lightGray),
              ),
              Text("Feb 16, 2025",
                  style:
                      Theme.of(context).textTheme.bodyMedium?.copyWith()),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("${orderModel.totalPrice} ${"syp".tr} ",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold
                    )),
                Text(
                  "(${orderModel.payMethod}) ",
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColor.lightGray),
                ),
                
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(top: 5),
            child: Text("Address: ${orderModel.locationModel!.city}, ${orderModel.locationModel!.street}",
                style: Theme.of(context).textTheme.bodySmall?.copyWith()),
          ),
          Row(
            children: [
              Container(
                margin: const EdgeInsets.only(top: 20),
                width: 100,
                height: 50,
                child: CustomButton(
                  text: "Update", 
                  onPressed: (){}, 
                  isDisabled: false),
              ),
              
            ],
          )
        ],
      ),
    );
  }
}
