import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/product_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/user/homepage/products/custome_producttile_fav.dart';
import 'package:frontend/view/widget/home/user/homepage/products/custome_producttile_image.dart';
import 'package:frontend/view/widget/home/user/homepage/products/custome_producttile_title.dart';
import 'package:frontend/view/widget/home/user/homepage/products/cutome_product_price.dart';
import 'package:frontend/view/widget/home/user/homepage/products/product_details.dart';
import 'package:get/get.dart';

class ProductTile extends StatelessWidget {
  final ProductModel productModel;

  const ProductTile({
    super.key,
    required this.productModel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      shadowColor: AppColor.shadowColor,
      clipBehavior: Clip.antiAlias,
      color: AppColor.tileColor,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                //product image
                Expanded(
                    child: CustomeProductTileImage(
                        image: productModel.images == null ||
                                productModel.images!.isEmpty
                            ? ""
                            : "${AppLink.images}/${productModel.images?[0]["path"]}")),
                //title and price
                Expanded(
                    child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomeProductTileTitle(
                          name:
                              "${translateDatabase(productModel.name, productModel.nameAr)}"),
                      CutomeProductPrice(
                        fontSize: 16,
                        price: productModel.price!,
                        discount: productModel.discount!,
                      )
                    ],
                  ),
                ))
              ],
            ),
          ),
          //discount
          Visibility(
            visible: productModel.discount != 0,
            child: Banner(
              message: "%${(productModel.discount!).toInt()} ${"off".tr}", 
              location: BannerLocation.topStart,
              color: AppColor.primaryColor,
            ),
            // child: Positioned(
            //     width: 60,
            //     height: 60,
            //     child: CustomDiscountContainer(
            //         discountText:
            //             "%${(productModel.discount!).toInt()} \n ${"off".tr}")),
          ),
          Positioned.fill(
              child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                ProductDetailsControllerImp controller =
                    Get.put(ProductDetailsControllerImp());
                controller.initialData(productModel);
                //Get.toNamed(AppRoute.productDetailsPage, arguments: {"productDetails": productModel});
                showModalBottomSheet(
                    isScrollControlled: true,
                    backgroundColor: AppColor.tileColor,
                    shape: const RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    context: context,
                    builder: (context) {
                      return const ProductDetails();
                    });
              },
            ),
          )),
          //favorite
          Positioned(
              bottom: 20,
              left: Directionality.of(context) == TextDirection.rtl ? 5 : null,
              right: Directionality.of(context) == TextDirection.rtl ? null : 5,
              child: CustomeProductTileFav(
                productModel: productModel,
              ))
        ],
      ),
    );
  }
}
