import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/orders/order_details_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/shared/orders/custom_driver_details_container.dart';
import 'package:frontend/view/widget/home/shared/orders/custom_order_product_list.dart';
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
            widget: ListView(
              padding: const EdgeInsets.all(15),
              children: [
                if(controller.orderModel?.status == "1" || controller.orderModel?.status == "2")
                CustomDriverDetailsContainer(
                  orderModel: controller.orderModel!,
                  onPressedCallButton: (){
                    controller.makingPhoneCall();
                  },
                ),
                CustomOrderProductList(productsList: controller.productsList,)
              ],
            )
          )),
    );
  }
}
