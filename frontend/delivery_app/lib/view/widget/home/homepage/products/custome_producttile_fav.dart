import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/favorite_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';

class CustomeProductTileFav extends StatelessWidget {
  final ProductModel productModel;
  const CustomeProductTileFav({
    super.key,
    required this.productModel,
  });

  @override
  Widget build(BuildContext context) {
    Get.put(FavoriteControllerImp());
    return GetBuilder<FavoriteControllerImp>(
        builder: (controller) => IconButton(
            onPressed: () {
              if(productModel.isFavorite == 1){
                productModel.isFavorite = 0;
                controller.removeFavorite(productModel.id!);
              }
              else if(productModel.isFavorite == 0){
                productModel.isFavorite = 1;
                controller.addFavorite(productModel.id!);
              }
            },
            icon: Icon(
              // Icons.favorite_outline,
              productModel.isFavorite == 0
                  ? Icons.favorite_outline
                  : Icons.favorite,
              color: AppColor.primaryColor,
              size: 30,
            )));
  }
}
