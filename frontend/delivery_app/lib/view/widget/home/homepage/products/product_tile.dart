import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/homepage/products/custom_discount_container.dart';
import 'package:frontend/view/widget/home/homepage/products/custome_producttile_fav.dart';
import 'package:frontend/view/widget/home/homepage/products/custome_producttile_image.dart';
import 'package:frontend/view/widget/home/homepage/products/custome_producttile_title.dart';
import 'package:frontend/view/widget/home/homepage/products/cutome_product_price.dart';

class ProductTile extends StatelessWidget {
  final String name;
  final double price;
  final double discount;
  final String image;
  final void Function() onTap;
  const ProductTile(
      {super.key,
      required this.name,
      required this.price,
      required this.image,
      required this.onTap,
      required this.discount});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          Container(
            color: AppColor.darkGray,
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Expanded(
                  child: CustomeProductTileImage(image: image),
                ),
                Expanded(
                    child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomeProductTileTitle(name: name),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CutomeProductPrice(
                            price: price,
                            discount: discount,
                          ),
                          const CustomeProductTileFav(),
                        ],
                      )
                    ],
                  ),
                ))
              ],
            ),
          ),
          Visibility(
            visible: discount != 0,
            child: Positioned(
                width: 60,
                height: 60,
                child: CustomDiscountContainer(
                    discountText: "%${(discount * 100).toInt()} \n OFF")),
          ),
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
            ),
           ))
        ],
      ),
    );
  }
}
