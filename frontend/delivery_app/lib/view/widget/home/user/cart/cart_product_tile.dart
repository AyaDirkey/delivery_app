import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/core/shared/custom_price.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/user/cart/custom_quantity_vertical.dart';
import 'package:get/get.dart';

class CartProductTile extends StatelessWidget {
  final int index;
  final ProductModel productModel;
  final void Function()? onTap;
  final void Function()? quantityAddOnPressed;
  final void Function()? quantityRemoveOnPressed;
  final void Function(String)? quantityOnFieldSubmitted;
  final TextEditingController quantityTextEditingController;
  const CartProductTile(
      {super.key,
      required this.index,
      required this.productModel,
      required this.onTap,
      this.quantityAddOnPressed,
      this.quantityRemoveOnPressed,
      this.quantityOnFieldSubmitted,
      required this.quantityTextEditingController});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      shadowColor: AppColor.shadowColor,
      clipBehavior: Clip.antiAlias,
      color: AppColor.tileColor,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(7),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //discount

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
                  height: 130,
                  width: 130,
                  child: productModel.images != null &&
                          productModel.images!.isNotEmpty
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
                  flex: 5,
                  child: Container(
                    height: 130,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        //product name
                        Text(
                          "${translateDatabase(productModel.name, productModel.nameAr)}",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        //price
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                margin: const EdgeInsets.only(top: 10),
                                child: CustomPrice(
                                  price: productModel.totalPrice!,
                                  isBold: true,
                                )),
                            Container(
                              margin: const EdgeInsets.only(top: 5),
                              width: double.infinity,
                              child: InkWell(
                                  onTap: onTap,
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          "${translateDatabase(productModel.shopModel?.name, productModel.shopModel?.nameAr)}",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      // const Icon(
                                      //   Icons.arrow_forward_sharp,
                                      //   color: AppColor.primaryColor,
                                      //   size: 15,
                                      // ),
                                    ],
                                  )),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                Expanded(
                    flex: 1,
                    child: CustomeQuantityVerticalContainer(
                      index: index,
                      textEditingController: quantityTextEditingController,
                      onFieldSubmitted: quantityOnFieldSubmitted,
                      addOnPressed: quantityAddOnPressed,
                      removeOnPressed: quantityRemoveOnPressed,
                    )),
              ],
            ),
          ),
          Visibility(
            visible: productModel.discount != 0,
            child: Banner(
              message: "%${(productModel.discount!)} ${"off".tr}",
              location: BannerLocation.topStart,
              color: AppColor.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
