import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/category_products_controller.dart';
import 'package:frontend/controller/homepage/homepage_controller.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/homepage/categories/category_tile.dart';
import 'package:get/get.dart';

class CategoriesList extends StatelessWidget{
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    CategoryProductsControllerImp categoryController = Get.put(CategoryProductsControllerImp());
    return GetBuilder<HomePageControllerImp>(
      builder: (controller) =>
      Container(
        margin: const EdgeInsets.only(top: 20),
        height: 100,
        child: ListView.separated(
          separatorBuilder: (context, index) => const SizedBox(width: 20,),
          scrollDirection: Axis.horizontal,
          itemCount: controller.categoriesList.length,
          itemBuilder: (context, index) {
            return CategoryTile(
              name: "${controller.categoriesList[index]["name"]}", 
              image: "${AppLink.imageCategories}/${controller.categoriesList[index]["image"]}", 
              onTap: (){
                if(index != controller.selectedCategory){
                  controller.setSelectedCategory(index);
                  categoryController.setCategoryDetails(
                    "${controller.categoriesList[index]["name"]}", 
                    index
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
              isSelected: index == controller.selectedCategory,);
          }
        ),
      ),
    );
  }
}