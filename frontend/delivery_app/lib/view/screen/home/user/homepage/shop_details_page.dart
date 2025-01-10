import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/shop_details_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/core/shared/custom_page_navigator.dart';
import 'package:frontend/core/shared/refresh_indicator.dart';
import 'package:frontend/view/widget/home/custom_floating_action_button.dart';
import 'package:frontend/view/widget/home/custome_title.dart';
import 'package:frontend/view/widget/home/user/homepage/products/products_list.dart';
import 'package:frontend/view/widget/home/user/homepage/shops/shop_images.dart';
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
        centerTitle: true,
        title: Text(
            "${translateDatabase(controller.shopDetails.name, controller.shopDetails.nameAr)}"),
        titleTextStyle: Theme.of(context).textTheme.titleLarge,
      ),
      body: AppRefreshIndicator(
        onRefresh: () => controller.getProducts(),
        child: GetBuilder<ShopDetailsControllerImp>(
            builder: (controller) => HandlingDataView(
                  statusRequest: controller.statusRequest,
                  widget: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    children: [
                      const ShopImages(),
                      Text(
                        "${translateDatabase(controller.shopDetails.description, controller.shopDetails.descriptionAr)}",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const CustomeTitle(title: "hp8"),
                      ProductsList(productsList: controller.productsList),
                      if(controller.pageModel != null)
                      if(controller.pageModel != null && controller.pageModel!.lastPage! > 1)
                      Center(
                        child: CustomPageNavigator(
                          pageModel: controller.pageModel!,
                          goToPage: controller.goToPage,
                        ),
                      )
                    ],
                  ),
                )),
      ),
    );
  }
}
