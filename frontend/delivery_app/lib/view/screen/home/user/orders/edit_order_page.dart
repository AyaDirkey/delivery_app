import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/orders/edit_order_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/core/shared/custom_button.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/view/widget/home/user/cart/cart_product_tile.dart';
import 'package:frontend/view/widget/home/user/checkout/order_summary.dart';
import 'package:get/get.dart';

class EditOrderPage extends StatelessWidget {
  const EditOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(EditOrderControllerImp());
    return Scaffold(
      appBar: AppBar(
          backgroundColor: AppColor.background,
          centerTitle: true,
          title: Text("Edit Order".tr),
          titleTextStyle: Theme.of(context).textTheme.titleLarge),
      backgroundColor: AppColor.background,
      body: GetBuilder<EditOrderControllerImp>(
          builder: (controller) => ListView(
                padding: const EdgeInsets.all(15),
                children: [
                  ...List.generate(controller.productsList.length, (index) {
                    ProductModel productModel = controller.productsList[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 30),
                      child: Dismissible(
                        key: Key("${productModel.id}"),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (direction)async{
                          if(controller.productsList.length > 1){
                            return true;
                          }
                          else{
                            return false;
                          }
                        },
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
                        },
                        background: Container(
                          color: AppColor.primaryColor,
                          alignment:
                              Directionality.of(context) == TextDirection.rtl
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                          padding: const EdgeInsets.all(20),
                          child: const Icon(
                            Icons.delete,
                            color: AppColor.white,
                            size: 30,
                          ),
                        ),
                        child: CartProductTile(
                            index: index,
                            productModel: productModel,
                            onTap: () {
                              controller.goToShop(index);
                            },
                            quantityOnFieldSubmitted: (value) {
                              int? newValue = int.tryParse(value);
                              if (newValue != null) {
                                controller.setQuantity(newValue, index);
                              }
                            },
                            quantityTextEditingController:
                                controller.textEditingControllerList[index],
                            quantityAddOnPressed: () {
                              controller.addQuantity(index);
                            },
                            quantityRemoveOnPressed: () {
                              controller.removeQuantity(index);
                            }),
                      ),
                    );
                  }),
                  //Calculate total price
                  OrderSummary(
                    subtotal: controller.subtotal ?? 0,
                    deliveryfree: controller.deliveryFee!,
                    total: controller.getTotal(),
                    productsCount: controller.productsList.length,
                  ),
                  //Go To checkout
                  SizedBox(
                    width: 300,
                    child: CustomButton(
                        text: "cart10".tr,
                        onPressed: () {
                          controller.goToCheckout();
                        },
                        isDisabled: false),
                  )
                ],
              )),
    );
  }
}
