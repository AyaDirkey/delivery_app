import 'package:flutter/material.dart';
import 'package:frontend/controller/home/driver/pending_orders_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/refresh_indicator.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/driver/custom_driver_appbar.dart';
import 'package:frontend/view/widget/home/shared/orders/order_driver_tile.dart';
import 'package:get/get.dart';

class PendingOrdersPage extends StatelessWidget {
  const PendingOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PendingOrdersControllerImp());
    return Scaffold(
        backgroundColor: AppColor.background,
        body: SafeArea(
          child: GetBuilder<PendingOrdersControllerImp>(builder: (controller) {
            return HandlingDataView(
              statusRequest: controller.statusRequest,
              widget: AppRefreshIndicator(
                onRefresh: () => controller.initialData(),
                child: ListView(
                  padding: const EdgeInsets.all(15),
                  children: [ 
                    CustomDriverAppbar(
                      name: "${controller.name}",
                      profilePicture: controller.profilePicture,
                      onPressedNotification: () {},
                    ),
                    CustomeTitle(title: "${controller.ordersList.length} ${"drv1".tr}"),
                    ...List.generate(controller.ordersList.length, (index) {
                      return OrderDriverTile(
                        ordersModel: controller.ordersList[index],
                        onDetailsPressed: (){
                          controller.goToOrderDetails(index);
                        },
                        showImage: false,
                      );
                    })
                  ],
                ),
              ),
            );
          }),
        ));
  }
}
