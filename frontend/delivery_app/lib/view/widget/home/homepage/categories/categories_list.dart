import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/homepage_controller.dart';
import 'package:frontend/data/model/categories_model.dart';
import 'package:frontend/view/widget/home/homepage/categories/category_tile.dart';
import 'package:get/get.dart';

class CategoriesList extends StatelessWidget{
  const CategoriesList({super.key});

  @override
  Widget build(BuildContext context) {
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
              index: index,
              categoriesModel: CategoriesModel.fromJson(controller.categoriesList[index]),
            );
          }
        ),
      ),
    );
  }
}