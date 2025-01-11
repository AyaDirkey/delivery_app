import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/homepage_controller.dart';
import 'package:frontend/core/class/handlingdataview.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/refresh_indicator.dart';
import 'package:frontend/view/screen/home/user/homepage/category_products_homepage_widget.dart';
import 'package:frontend/view/screen/home/user/homepage/search_homepage.dart';
import 'package:frontend/view/screen/home/user/homepage/shops_homepage_widget.dart';
import 'package:frontend/view/widget/home/user/homepage/custom_appbar.dart';
import 'package:frontend/view/widget/home/user/homepage/categories/categories_list.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomePageControllerImp());
    return Scaffold(
        backgroundColor: AppColor.background,
        body: SafeArea(
          child: GetBuilder<HomePageControllerImp>(
            builder: (controller) => AppRefreshIndicator(
                onRefresh: () => controller.getCategories(),
                child: HandlingDataView(
                  statusRequest: controller.statusRequest,
                  widget: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    children: [
                      CustomHomePageAppbBar(
                        searchHintText: "hp1".tr,
                        onFieldSubmitted: (value) {
                          if (value != "") {
                            controller.onSearch();
                            controller.search();
                          }
                        },
                        onSearchIconPressed: () {
                          if (controller.searchController!.text != "") {
                            controller.onSearch();
                            controller.search();
                          }
                        },
                        onChanged: (value) {
                          controller.checkSearch(value);
                        },
                        onPressedNotification: () {
                          controller.goToNotificationPage();
                        },
                        searchcontroller: controller.searchController!,
                        notificationCount: controller.newNotificationCount ?? 0,
                      ),
                      !controller.isSearching
                          ? Column(
                              children: [
                                const CategoriesList(),
                                controller.selectedCategory == -1
                                    ? const ShopsHomePageWidget()
                                    : const CategoryProductsHomepageWidget()
                              ],
                            )
                          : const SearchHomepage()
                    ],
                  ),
                )),
          ),
        ));
  }
}
