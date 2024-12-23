import 'package:flutter/material.dart';
import 'package:frontend/controller/cartpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/view/widget/auth/custom_button.dart';
import 'package:frontend/view/widget/home/cart/cart_product_list.dart';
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
        appBar: AppBar(
            actions: [
              IconButton(
                  onPressed: () {
                    controller.clearCart();
                  },
                  icon: const Icon(
                    Icons.delete_outline,
                    size: 30,
                  ))
            ],
            backgroundColor: AppColor.background,
            foregroundColor: AppColor.primaryColor,
            centerTitle: true,
            title: const Text("Cart"),
            titleTextStyle: Theme.of(context).textTheme.titleLarge),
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
                            color: AppColor.darkGray,
                            borderRadius: BorderRadius.circular(50) // Border color
                          ),
                          child: const Icon(
                            Icons.shopping_basket_outlined,
                            size: 30,
                            color: AppColor.gray,
                          ),
                        ),
                        const Text("Your Cart is Empty"),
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
                                    ProductModel.fromJson(
                                        controller.productsList[index]);
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 30),
                                  child: Dismissible(
                                    key: Key(productModel.name!),
                                    direction: DismissDirection.endToStart,
                                    onDismissed: (direction) {
                                      controller.removeProduct(index);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(SnackBar(
                                        content: Text(
                                            "${productModel.name} has been deleted"),
                                        action: SnackBarAction(
                                          onPressed: () {
                                            controller.insertProduct(
                                                index, productModel.toJson());
                                          },
                                          label: 'UNDO',
                                        ),
                                      ));
                                    },
                                    background: Container(
                                      color: AppColor.primaryColor,
                                      alignment: Alignment.centerRight,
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
                                children: [
                                  CustomeCartPriceContainer(
                                    title: 'Subtotal',
                                    price: '${controller.getSubtotal()} SYP',
                                    isBold: false,
                                  ),
                                  CustomeCartPriceContainer(
                                    title: 'Delivery fee',
                                    price: '${controller.deliveryFree} SYP',
                                    isBold: false,
                                  ),
                                  const Divider(),
                                  CustomeCartPriceContainer(
                                    title: 'Total',
                                    price: '${controller.getTotal()} SYP',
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
                                text: "Go to Checkout",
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
