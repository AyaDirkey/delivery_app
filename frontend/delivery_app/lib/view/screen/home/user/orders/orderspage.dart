import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/orders/orderspage_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/box_shadow.dart';
import 'package:frontend/core/shared/custom_page_navigator.dart';
import 'package:frontend/core/shared/refresh_indicator.dart';
import 'package:frontend/view/widget/home/shared/orders/order_driver_tile.dart';
import 'package:get/get.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrdersPageControllerImp());
    return SafeArea(
      child: GetBuilder<OrdersPageControllerImp>(
          builder: (controller) => AppRefreshIndicator(
              onRefresh: () => controller.getOrders(),
              child: HandlingDataView(
                  statusRequest: controller.statusRequest,
                  widget: controller.ordersList.isNotEmpty
                      ? ListView(
                          padding: const EdgeInsets.all(15),
                          children: [
                            Text(
                              "orders2".tr,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(fontSize: 30),
                            ),
                            Container(
                              width: Get.width,
                              margin: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "orders8".tr,
                                    style:
                                        Theme.of(context).textTheme.bodyMedium,
                                  ),
                                  Switch(
                                    value: controller.showRecieved,
                                    onChanged: (value) {
                                      controller.showRecievedOrders();
                                    },
                                    activeColor: AppColor.primaryColor,
                                  )
                                ],
                              ),
                            ),
                            ...List.generate(controller.ordersList.length,
                                (index) {
                              return OrderDriverTile(
                                  ordersModel: controller.ordersList[index],
                                  onDetailsPressed: () {
                                    controller.goToOrderDetailsPage(index);
                                  },
                                  showImage: false,
                                  showStatus: true);
                            }),
                            if(controller.pageModel != null && controller.pageModel!.lastPage! > 1)
                            Center(
                              child: CustomPageNavigator(
                                pageModel: controller.pageModel!,
                                goToPage: controller.goToPage,
                              ),
                            )
                          ],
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
                                          borderRadius:
                                              BorderRadius.circular(50),
                                          boxShadow: [
                                            appBoxShadow()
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
                                      style:
                                          Theme.of(context).textTheme.bodyLarge,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )))),
    );
  }
}
