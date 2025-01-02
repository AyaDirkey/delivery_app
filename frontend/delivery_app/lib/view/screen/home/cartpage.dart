import 'package:flutter/material.dart';
import 'package:frontend/controller/cartpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:frontend/view/widget/home/cart/cart_product_list.dart';
import 'package:frontend/view/widget/home/cart/custome_cart_appbar.dart';
import 'package:frontend/view/widget/home/cart/custome_cart_total.dart';
import 'package:frontend/view/widget/home/cart/custome_empty_cart.dart';
import 'package:get/get.dart';

class Cartpage extends StatelessWidget {
  const Cartpage({super.key});

  @override
  Widget build(BuildContext context) {
    CartpageControllerImp controller = Get.put(CartpageControllerImp());
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) {
          return;
        }
        final navigator = Navigator.of(context);
        bool value = await controller.editCart();
        if (value) {
          navigator.pop(result);
        }
      },
      child: Scaffold(
        appBar: const CustomeCartAppbar(),
        backgroundColor: AppColor.background,
        body: GetBuilder<CartpageControllerImp>(
            builder: (controller) => controller.productsList.isEmpty
                ? const CustomeEmptyCart()
                : Container(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      children: [
                        Expanded(
                          flex: 10,
                          child: ListView.builder(
                              itemCount: controller.productsList.length,
                              itemBuilder: (context, index) {
                                ProductModel productModel =
                                    controller.productsList[index];
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 30),
                                  child: Dismissible(
                                    key: Key("${productModel.id}"),
                                    direction: DismissDirection.endToStart,
                                    onDismissed: (direction) {
                                      controller.removeProduct(index);
                                      bottomSnackBar("cart6",
                                          "${translateDatabase(productModel.name, productModel.nameAr)} ${"cart5".tr}",
                                          textButton: TextButton(
                                              onPressed: () {
                                                controller.insertProduct(
                                                    index, productModel);
                                                Get.back();
                                              },
                                              child: Text(
                                                "undo".tr,
                                                style: const TextStyle(
                                                    color: AppColor.redColor),
                                              )));
                                      // ScaffoldMessenger.of(context)
                                      //     .showSnackBar(SnackBar(
                                      //   content: Text(
                                      //       "${translateDatabase(productModel.name, productModel.nameAr)} ${"cart5".tr}"),
                                      //   action: SnackBarAction(
                                      //     onPressed: () {
                                      //       controller.insertProduct(
                                      //           index, productModel);
                                      //     },
                                      //     label: 'undo'.tr,
                                      //   ),
                                      // ));
                                    },
                                    background: Container(
                                      color: AppColor.primaryColor,
                                      alignment: Directionality.of(context) ==
                                              TextDirection.rtl
                                          ? Alignment.centerLeft
                                          : Alignment.centerRight,
                                      padding: const EdgeInsets.all(20),
                                      child: const Icon(
                                        Icons.delete,
                                        color: AppColor.white,
                                        size: 30,
                                      ),
                                    ),
                                    child: CartProductList(
                                      index: index,
                                      productModel: productModel,
                                      onTap: () {
                                        controller.goToShop(index);
                                      },
                                    ),
                                  ),
                                );
                              }),
                        ),
                        //Calculate total price
                        Expanded(
                            flex: 3,
                            child: CustomeCartTotal(
                              subtotal: controller.getSubtotal(),
                              deliveryfee: controller.deliveryFee!,
                              total: controller.getTotal(),
                            )),
                        //Go To checkout
                        Expanded(
                          flex: 1,
                          child: SizedBox(
                            width: 300,
                            child: CustomButton(
                                text: "cart10".tr,
                                onPressed: () {
                                  controller.goToCheckout();
                                },
                                isDisabled: false),
                          ),
                        )
                      ],
                    ),
                  )),
      ),
    );
  }
}
