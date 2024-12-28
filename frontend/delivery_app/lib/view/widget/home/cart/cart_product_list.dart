import 'package:flutter/material.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/cart/custom_quantity_vertical.dart';
import 'package:get/get.dart';

import '../../../../core/constant/color.dart';

class CartProductList extends StatelessWidget {
  final int index;
  final ProductModel productModel;
  const CartProductList(
      {super.key, required this.index, required this.productModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
          color: AppColor.background,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.4),
              offset: const Offset(0, 2),
              blurRadius: 5,
              spreadRadius: 2,
            )
          ]),
      height: 140,
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColor.lightGray,
                      AppColor.white,
                    ]),
                borderRadius: BorderRadius.circular(10)),
            height: 120,
            width: 120, 
            child: productModel.images != null && productModel.images!.isNotEmpty
            ? Image.network(
              "${AppLink.images}/${productModel.images?[0]["path"]}",
              fit: BoxFit.contain,
            ): const Center(child: Text("no image found")),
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
                    "${translateDatabase(productModel.name, productModel.nameAr)}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  //price
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: Text(
                      "${productModel.totalPrice} ${"syp".tr}",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColor.primaryColor),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
              flex: 1,
              child: CustomeQuantityVerticalContainer(index: index))
        ],
      ),
    );
  }
}
