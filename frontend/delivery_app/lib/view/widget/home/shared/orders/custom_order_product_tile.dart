import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/core/shared/custom_price.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get.dart';

class CustomOrderProductTile extends StatelessWidget {
  final ProductModel productModel;
  final void Function()? onTap;
  const CustomOrderProductTile(
      {super.key, required this.productModel, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 6,
        shadowColor: AppColor.shadowColor,
        clipBehavior: Clip.antiAlias,
        color: AppColor.tileColor,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(
              decoration: BoxDecoration(
              color: AppColor.transparentdark,
                  // gradient: const LinearGradient(
                  //     begin: Alignment.topLeft,
                  //     end: Alignment.bottomRight,
                  //     colors: [
                  //       AppColor.lightGray,
                  //       AppColor.white,
                  //     ]),
                  borderRadius: BorderRadius.circular(20 - 10)),
              height: 100,
              width: 100,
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
                height: 100,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    //Product name
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${translateDatabase(productModel.name, productModel.nameAr)}",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          //quantity
                          Text(
                            "${"orders10".tr}: ${productModel.demandedQuantity}",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontSize: 14),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      flex: 1,
                      child: CustomPrice(
                          price: (productModel.orderPrice! *
                              productModel.demandedQuantity!),
                          isBold: true),
                    ),

                    if (onTap != null)
                      Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            // margin: const EdgeInsets.only(top: 10),
                            child: //product price
                                CustomPrice(
                                    price: (productModel.orderPrice! *
                                        productModel.demandedQuantity!),
                                    isBold: true),
                          ),
                          SizedBox(
                            width: double.infinity,
                            child: InkWell(
                                onTap: onTap,
                                child: Row(
                                  children: [
                                    Text(
                                      "${translateDatabase(productModel.shopModel?.name, productModel.shopModel?.nameAr)}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                              fontWeight: FontWeight.bold),
                                    ),
                                    const Icon(
                                      Icons.arrow_forward_sharp,
                                      color: AppColor.primaryColor,
                                      size: 15,
                                    ),
                                  ],
                                )),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ]),
        ));
  }
}
