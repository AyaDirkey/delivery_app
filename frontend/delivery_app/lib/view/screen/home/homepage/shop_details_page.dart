import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/shop_details_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/custom_floating_action_button.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/homepage/products/products_list.dart';
import 'package:frontend/view/widget/home/homepage/shops/shop_images.dart';
import 'package:get/get.dart';

class ShopDetailsPage extends StatelessWidget {
  const ShopDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    ShopDetailsControllerImp controller = Get.put(ShopDetailsControllerImp());
    return Scaffold(
      floatingActionButton: const CustomFloatingActionButton(),
      backgroundColor: AppColor.background,
      appBar: AppBar(
          backgroundColor: AppColor.background,
          foregroundColor: AppColor.primaryColor,
          centerTitle: true,
          title: Text("${controller.shopDetails!.name}"),
          titleTextStyle: Theme.of(context)
              .textTheme
              .titleLarge,
      ),
      body: GetBuilder<ShopDetailsControllerImp>(
          builder: (controller) => HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: ListView(
                      children: [
                        const ShopImages(),
                        Text(
                          "${controller.shopDetails!.description}",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const CustomeTitle(title: "For You"),
                        ProductsList(productsList: controller.productsList),
                      ],
                    )),
              )),
    );
  }
}
