import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomeProductTileFav extends StatelessWidget {
  // final int productid;
  const CustomeProductTileFav({
    super.key, 
    // required this.productid
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: (){
          // if(controller.isFavorite[productid]!){
          //   controller.setFavorite(productid, false);
          // }
          // else {
          //   controller.setFavorite(productid, true);
          // }
        },
        icon: const Icon(
          Icons.favorite_outline,
          // controller.isFavorite[productid]!
          // ? Icons.favorite_outline
          // : Icons.favorite,
          color: AppColor.primaryColor,
          size: 30,
        ));
  }
}
