import 'package:flutter/material.dart';
import 'package:frontend/controller/cartpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:frontend/view/widget/home/cart/cart_product_list.dart';
import 'package:frontend/view/widget/home/cart/custome_cart_appbar.dart';
import 'package:frontend/view/widget/home/cart/custome_cart_price_container.dart';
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
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                              color: AppColor.background,
                              borderRadius: BorderRadius.circular(50),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColor.black.withOpacity(0.4),
                                  offset: const Offset(0, 2),
                                  blurRadius: 5,
                                  spreadRadius: 2,
                                )
                              ] // Border color
                              ),
                          child: const Icon(
                            Icons.shopping_basket_outlined,
                            size: 30,
                            color: AppColor.gray,
                          ),
                        ),
                        Text(
                          "hp12".tr,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        InkWell(
                          onTap: () {
                            controller.goToHomePage();
                          },
                          child: Text(
                            "hp13".tr,
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                    color: AppColor.primaryColor,
                                    fontWeight: FontWeight.bold),
                          ),
                        )
                      ],
                    ),
                  )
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
                                    key: Key(translateDatabase(productModel.name, productModel.nameAr)),
                                    direction: DismissDirection.endToStart,
                                    onDismissed: (direction) {
                                      controller.removeProduct(index);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                        content: Text(
                                            "${translateDatabase(productModel.name, productModel.nameAr)} ${"hp15".tr}"),
                                        action: SnackBarAction(
                                          onPressed: () {
                                            controller.insertProduct(
                                                index, productModel);
                                          },
                                          label: 'undo'.tr,
                                        ),
                                      ));
                                    },
                                    background: Container(
                                      color: AppColor.primaryColor,
                                      alignment: Directionality.of(context) == TextDirection.rtl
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
                                    ),
                                  ),
                                );
                              }),
                        ),
                        Expanded(
                            flex: 3,
                            child: SizedBox(
                              width: double.infinity,
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CustomeCartPriceContainer(
                                    title: 'hp7'.tr,
                                    price: '${controller.getSubtotal()} ${"syp".tr}',
                                    isBold: false,
                                  ),
                                  CustomeCartPriceContainer(
                                    title: 'hp8'.tr,
                                    price: '${controller.deliveryFee} ${"syp".tr}',
                                    isBold: false,
                                  ),
                                  const Divider(),
                                  CustomeCartPriceContainer(
                                    title: 'hp9'.tr,
                                    price: '${controller.getTotal()} ${"syp".tr}',
                                    isBold: true,
                                  ),
                                ],
                              ),
                            )),
                        Expanded(
                          flex: 1,
                          child: SizedBox(
                            width: 300,
                            child: CustomButton(
                                text: "hp10".tr,
                                onPressed: () {},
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
