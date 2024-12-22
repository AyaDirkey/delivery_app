import 'package:flutter/material.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/cart/custom_quantity_vertical.dart';

import '../../../../core/constant/color.dart';

class CartProductList extends StatelessWidget{
  final int index;
  final ProductModel productModel;
  const CartProductList({super.key, required this.index, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 30),
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: AppColor.darkGray,
        borderRadius: BorderRadius.circular(10)
      ),
      height: 140,
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                  colors: [
                  AppColor.darkGray,
                  AppColor.lightGray,
                  AppColor.white,
              ]),
              borderRadius: BorderRadius.circular(10)
            ),
            height: 120,
            width: 120,
            child: Image.network(
              "${AppLink.imageProduct}/${productModel.image}",
              fit: BoxFit.contain,
            ),
          ),
          Expanded(
            flex: 5,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "${productModel.name}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold
                    ),
                  ),
                  //price
                  Container(margin: const EdgeInsets.only(top: 10),
                    child: Text(
                        "${productModel.totalPrice} SYP",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColor.primaryColor
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: CustomeQuantityVerticalContainer(index: index)
          )
        ],
      ),
    );
  }
}