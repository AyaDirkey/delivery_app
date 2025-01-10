import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/orders/order_details_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/user/orders/custom_order_product_tile.dart';
import 'package:frontend/view/widget/home/user/orders/order_details_appbar.dart';
import 'package:get/get.dart';

class OrderDetailsPage extends StatelessWidget {
  const OrderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrderDetailsControllerImp());
    return GetBuilder<OrderDetailsControllerImp>(
      builder: (controller) => Scaffold(
          backgroundColor: AppColor.background,
          appBar: const OrderDetailsAppbar(),
          body: HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: controller.productsList.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  child: CustomOrderProductTile(
                      productModel: controller.productsList[index]),
                );
              },
            ),
          )),
    );
  }
}
