import 'package:flutter/material.dart';
import 'package:frontend/controller/orders/order_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:get/get.dart';

class OrderDetailsAppbar extends GetView<OrderDetailsControllerImp>
    implements PreferredSizeWidget {
  const OrderDetailsAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
        actions: [
          if (controller.orderModel!.status == "pending")
            PopupMenuButton<String>(
                color: AppColor.background,
                onSelected: (value) {
                  if (value == 'edit') {
                    // _editOrder(context);
                  } else if (value == 'cancel') {
                    confirmDialog(
                        "Are you sure you want to cancel your order??", () {
                      controller.cancelOrder();
                    });
                  }
                },
                icon: const Icon(
                  Icons.more_vert,
                  size: 30,
                ),
                offset: const Offset(0, 50),
                itemBuilder: (BuildContext context) {
                  return [
                    PopupMenuItem<String>(
                      value: 'edit',
                      child: Text('Edit Order',
                          style: Theme.of(context).textTheme.bodyMedium),
                    ),
                    PopupMenuItem<String>(
                      value: 'cancel',
                      child: Text('Cancel Order',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(color: AppColor.redColor)),
                    )
                  ];
                })
        ],
        backgroundColor: AppColor.background,
        foregroundColor: AppColor.primaryColor,
        centerTitle: true,
        title: Text("Order Details".tr),
        titleTextStyle: Theme.of(context).textTheme.titleLarge);
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
