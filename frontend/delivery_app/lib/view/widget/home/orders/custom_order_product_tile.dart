import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get.dart';

class CustomOrderProductTile extends StatelessWidget {
  final ProductModel productModel;
  const CustomOrderProductTile({super.key, required this.productModel});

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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            child:
                productModel.images != null && productModel.images!.isNotEmpty
                    ? Image.network(
                        "${AppLink.images}/${productModel.images?[0]["path"]}",
                        fit: BoxFit.contain,
                      )
                    : Center(
                        child: Text(
                        "hp7".tr,
                        style: Theme.of(context).textTheme.bodySmall,
                      )),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "${translateDatabase(productModel.name, productModel.nameAr)}",
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "price",
                    style: Theme.of(context).textTheme.bodySmall
                  ),
                ],
              ),
            ),
          ),
        ]));
  }
}
