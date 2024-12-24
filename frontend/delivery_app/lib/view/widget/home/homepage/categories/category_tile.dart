import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:frontend/controller/homepage/category_products_controller.dart';
import 'package:frontend/controller/homepage/homepage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/model/categories_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get.dart';

class CategoryTile extends GetView<HomePageControllerImp> {
  final int index;
  final CategoriesModel categoriesModel;
  const CategoryTile({
    super.key, 
    required this.index, 
    required this.categoriesModel
  });

  @override
  Widget build(BuildContext context) {
    CategoryProductsControllerImp categoryController = Get.put(CategoryProductsControllerImp());
    return SizedBox(
      height: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: (){
                if(index != controller.selectedCategory){
                  controller.setSelectedCategory(index);
                  categoryController.setCategoryDetails(
                    "${categoriesModel.name}", 
                    categoriesModel.id!
                  );
                }
                else {
                  controller.setSelectedCategory(-1);
                  categoryController.setCategoryDetails(
                    "", 
                    -1
                  );
                }
              },
            child: Container(
                height: 60,
                width: 60,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    color:
                        index == controller.selectedCategory ? AppColor.primaryColor : AppColor.darkGray),
                child: SvgPicture.network(
                  "${AppLink.images}/${categoriesModel.image}",
                  // ignore: deprecated_member_use
                  color: index == controller.selectedCategory ? AppColor.white : AppColor.gray,
                )),
          ),
          const SizedBox(
            height: 10,
          ),
          Text(
            "${categoriesModel.name}",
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
