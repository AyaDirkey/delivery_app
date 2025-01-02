import 'package:flutter/material.dart';
import 'package:frontend/controller/orders/orderspage_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/orders/custom_order_tile.dart';
import 'package:get/get.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrdersPageControllerImp());
    return GetBuilder<OrdersPageControllerImp>(
        builder: (controller) => RefreshIndicator(
            backgroundColor: AppColor.white,
            color: AppColor.primaryColor,
            onRefresh: () => controller.getOrders(),
            child: HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: controller.ordersList.isNotEmpty
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: ListView(
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(vertical: 20),
                              child: Text(
                                "orders2".tr,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                        color: AppColor.primaryColor,
                                        fontSize: 30),
                              ),
                            ),
                            ...List.generate(controller.ordersList.length,
                                (index) {
                              return Container(
                                margin: const EdgeInsets.only(
                                    bottom: 30, right: 7, left: 7),
                                child: CustomOrderTile(
                                  orderModel: controller.ordersList[index],
                                  onTap: () {
                                    controller.goToOrderDetailsPage(index);
                                  },
                                ),
                              );
                            })
                          ],
                        ),
                      )
                    : ListView(
                      children: [
                        SizedBox(
                          height: Get.height - 70,
                          child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 20),
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                        color: AppColor.background,
                                        borderRadius: BorderRadius.circular(50),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColor.black.withOpacity(0.4),
                                            offset: const Offset(0, 2),
                                            blurRadius: 5,
                                            spreadRadius: 2,
                                          )
                                        ] // Border color
                                        ),
                                    child: const Icon(
                                      Icons.list_alt,
                                      size: 30,
                                      color: AppColor.gray,
                                    ),
                                  ),
                                  Text(
                                    "orders1".tr,
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                        ),
                      ],
                    ))));
  }
}
