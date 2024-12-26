import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:frontend/controller/homepage/category_products_controller.dart';
import 'package:frontend/controller/homepage/homepage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/data/model/categories_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get.dart';

class CategoryTile extends GetView<HomePageControllerImp> {
  final int index;
  final CategoriesModel categoriesModel;
  const CategoryTile(
      {super.key, required this.index, required this.categoriesModel});

  @override
  Widget build(BuildContext context) {
    CategoryProductsControllerImp categoryController =
        Get.put(CategoryProductsControllerImp());
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      height: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () {
              if (index != controller.selectedCategory) {
                controller.setSelectedCategory(index);
                categoryController.setCategoryDetails(categoriesModel);
              } else {
                controller.setSelectedCategory(-1);
                categoryController.setCategoryDetails(null);
              }
            },
            child: Container(
                height: 60,
                width: 60,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          blurRadius: 3,
                          color: AppColor.black.withOpacity(0.4),
                          offset: const Offset(0, 4))
                    ],
                    borderRadius: BorderRadius.circular(30),
                    gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          index == controller.selectedCategory
                              ? AppColor.redColor
                              : AppColor.lightGray2,
                          index == controller.selectedCategory
                              ? AppColor.primaryColor
                              : AppColor.white,
                        ])),
                // color: index == controller.selectedCategory
                //     ? AppColor.primaryColor
                //     : AppColor.background),
                child: categoriesModel.images!.isNotEmpty
                    ? SvgPicture.network(
                        "${AppLink.images}/${categoriesModel.images![0]["path"]}",
                        // ignore: deprecated_member_use
                        color: index == controller.selectedCategory
                            ? AppColor.white
                            : AppColor.gray,
                      )
                    : Center(
                        child: Text("image not found",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontStyle: FontStyle.italic)))),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            "${translateDatabase(categoriesModel.name, categoriesModel.nameAr)}",
            style: index == controller.selectedCategory
                ? Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColor.primaryColor)
                : Theme.of(context).textTheme.bodySmall,
          )
        ],
      ),
    );
  }
}
