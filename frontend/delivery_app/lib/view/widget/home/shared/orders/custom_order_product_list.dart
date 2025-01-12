import 'package:flutter/material.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/view/widget/home/shared/orders/custom_order_product_tile.dart';
import 'package:get/get.dart';

class CustomOrderProductList extends StatelessWidget {
  final List productsList;
  const CustomOrderProductList({super.key, required this.productsList});

  @override
  Widget build(BuildContext context) {
    return Column( 
      children: [
        ...List.generate(
            productsList.length,
            (index) {
              return Column(
                children: [
                  if (index == 0 ||
                      productsList[index].shopModel?.id !=
                          productsList[index - 1].shopModel?.id)
                    SizedBox(
                        width: Get.width,
                        child: Text(
                          translateDatabase(productsList[index].shopModel?.name,
                              productsList[index].shopModel?.nameAr),
                          style: Theme.of(context).textTheme.titleSmall,
                        )),
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child:
                        CustomOrderProductTile(productModel: productsList[index]),
                  ),
                ],
              );
            }),
      ],
    );
  }
}
