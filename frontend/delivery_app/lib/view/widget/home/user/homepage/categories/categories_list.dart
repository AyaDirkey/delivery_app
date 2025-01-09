import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/homepage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/model/categories_model.dart';
import 'package:frontend/view/widget/home/user/homepage/categories/category_tile.dart';
import 'package:get/get.dart';

class CategoriesList extends StatelessWidget {
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageControllerImp>(
      builder: (controller) => Container(
        margin: const EdgeInsets.only(top: 20),
        height: 100,
        child: ListView.separated(
            controller: controller.categoryScrollController,
            separatorBuilder: (context, index) => const SizedBox(
                  width: 20,
                ),
            scrollDirection: Axis.horizontal,
            itemCount: controller.categoriesList.length + 1,
            itemBuilder: (context, index) {
              if (index == controller.categoriesList.length) {
                if (controller.categoryPageModel?.nextPageUrl != null) {
                  return const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(
                      child: CircularProgressIndicator(
                        color: AppColor.primaryColor,
                      ),
                    ),
                  );
                } else {
                  return const SizedBox(); // If no more data, don't show anything
                }
              }
              return CategoryTile(
                index: index,
                categoriesModel:
                    CategoriesModel.fromJson(controller.categoriesList[index]),
              );
            }),
      ),
    );
  }
}
