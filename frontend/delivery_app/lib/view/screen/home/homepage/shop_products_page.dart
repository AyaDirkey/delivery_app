import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/shop_products_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/custom_floating_action_button.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/homepage/product_tile.dart';
import 'package:get/get.dart';

class ShopProductsPage extends StatelessWidget {
  const ShopProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    ShopProductsControllerImp controller = Get.put(ShopProductsControllerImp());
    return Scaffold(
      floatingActionButton: const CustomFloatingActionButton(),
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: const Color(0xFFCC5E36),
        foregroundColor: AppColor.white,
        centerTitle: true,
        title: Text("${controller.shopDetails!["name"]}"),
        titleTextStyle: Theme.of(context).textTheme.titleLarge
      ),
      body: GetBuilder<ShopProductsControllerImp>(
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
                      "${AppLink.imageShops}/${controller.shopDetails!["image"]}"
                    ),
                  ),
                  Text(
                    "This is the shop's description, i will add it later but rn i am lazy and waiting for the back-end developers to add it",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const CustomeTitle(title: "For You"),
                  
                  GridView.count(
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.55,
                    children: List.generate(
                      5,
                      (index) {
                        return ProductTile(
                          name: 'Hello',
                          price: 20000,
                          discount: 0.2,
                          image: AppImageAsset.onboarding1,
                          onTap: (){},
                        );
                      },
                    ))
                    ],
                  )
            ),
          )
      ),
    );
  }
}
