import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/homepage/products/custom_discount_container.dart';
import 'package:frontend/view/widget/home/homepage/products/custome_producttile_fav.dart';
import 'package:frontend/view/widget/home/homepage/products/custome_producttile_image.dart';
import 'package:frontend/view/widget/home/homepage/products/custome_producttile_title.dart';
import 'package:frontend/view/widget/home/homepage/products/cutome_product_price.dart';

class ProductTile extends StatelessWidget {
  final ProductModel productModel;
   
  const ProductTile(
      {super.key, 
      required this.productModel,
    });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20)
      ),
      elevation: 2,
      shadowColor: AppColor.gray,
      clipBehavior: Clip.antiAlias,
      color: AppColor.darkGray,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Expanded(
                  child: CustomeProductTileImage(image: "${AppLink.imageProduct}/${productModel.image}"),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomeProductTileTitle(name: "${productModel.name}"),
                        CutomeProductPrice(
                          price: productModel.price!,
                          discount: productModel.discount!,
                        )
                      ],
                  ),
                ))
              ],
            ),
          ),
          Visibility(
            visible: productModel.discount != 0,
            child: Positioned(
                width: 60,
                height: 60,
                child: CustomDiscountContainer(
                    discountText: "%${(productModel.discount! * 100).toInt()} \n OFF")),
          ),
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: (){},
              ),
          )),
          const Positioned(
              bottom: 35,
              right: 5,
              child: CustomeProductTileFav(
                // productid: productModel.id!,
              ))
        ],
      ),
    );
  }
}
