import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/shop_details_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/custom_floating_action_button.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/homepage/products/products_list.dart';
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
        titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: AppColor.primaryColor
        )
      ),
      body: GetBuilder<ShopDetailsControllerImp>(
        builder: (controller) =>
          HandlingDataView(
            statusRequest: controller.statusRequest,
             widget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: ListView(
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 20),
                    width: double.infinity,
                    child: Image.network(
                      "${AppLink.images}/${controller.shopDetails!.images?[0]["path"]}",
                      fit: BoxFit.cover,
                    ),
                  ),
                  Text(
                    "This is the shop's description, i will add it later but rn i am lazy and waiting for the back-end developers to add it",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const CustomeTitle(title: "For You"),
                  
                  ProductsList(productsList: controller.productsList),
                ],
              )
            ),
          )
      ),
    );
  }
}
