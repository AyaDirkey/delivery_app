import 'package:flutter/material.dart';
import 'package:frontend/controller/orderspage_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/orders/custom_order_tile.dart';
import 'package:get/get.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrdersPageControllerImp>(
        builder: (controller) => RefreshIndicator(
          onRefresh: () => controller.getOrders(),
          child: HandlingDataView(
            statusRequest: controller.statusRequest, 
            widget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: ListView(
                children: [
                  Container(
                        margin: const EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          "Your Orders".tr,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColor.primaryColor,
                            fontSize: 30
                          ),
                        ),
                      ),
                      ...List.generate(
                        controller.ordersList.length, 
                        (index){
                          return CustomOrderTile(orderModel: controller.ordersList[index],);
                        }
                      )
                ],
              ),
            )
     )));
  }
}
