import 'package:flutter/material.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';

abstract class EditOrderController extends GetxController {
  setQuantity(int value, int index);
  removeQuantity(int index);
  removeProduct(int index);
  addQuantity(int index);
  insertProduct(index, removedItem);
  goToShop(index);
  initialData();
  getSubtotal();
  setPrice(index);
  double getTotal();
  goToCheckout();
}

class EditOrderControllerImp extends EditOrderController {
  List<ProductModel> productsList = [];
  List<TextEditingController> textEditingControllerList = [];

  OrdersModel? orderModel;
  double? deliveryFee;
  double? subtotal;

  @override
  initialData() {
    productsList = Get.arguments["productsList"];
    orderModel = Get.arguments["orderModel"];
    for (var product in productsList) {
      TextEditingController textEditingController = TextEditingController();
      textEditingController.text = product.demandedQuantity.toString();
      textEditingControllerList.add(textEditingController);
    }
    deliveryFee = 20000.0;
    getSubtotal();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  @override
  removeQuantity(int index) {
    if (textEditingControllerList[index].text == "") {
      textEditingControllerList[index].text =
          productsList[index].demandedQuantity.toString();
    } else {
      int quantity = int.parse(textEditingControllerList[index].text);
      if (quantity != 1) {
        quantity--;
        productsList[index].demandedQuantity = quantity;
        textEditingControllerList[index].text = quantity.toString();
        setPrice(index);
        subtotal = subtotal! - productsList[index].finalPrice!;
      }
    }
    update();
  }

  @override
  addQuantity(int index) {
    if (textEditingControllerList[index].text == "") {
      textEditingControllerList[index].text =
          productsList[index].demandedQuantity.toString();
    } else {
      int quantity = int.parse(textEditingControllerList[index].text);
      if (quantity < productsList[index].quantity!) {
        quantity++;
        productsList[index].demandedQuantity = quantity;
        textEditingControllerList[index].text = quantity.toString();
        setPrice(index);
        subtotal = subtotal! + productsList[index].finalPrice!;
      }
    }

    update();
  }

  @override
  setQuantity(int value, int index) {
    subtotal = subtotal! - productsList[index].totalPrice!;
    if (value <= 1) {
      textEditingControllerList[index].text = "1";
    } else if (value >= productsList[index].quantity!) {
      textEditingControllerList[index].text =
          productsList[index].quantity.toString();
    } else {
      textEditingControllerList[index].text = value.toString();
    }
    productsList[index].demandedQuantity =
        int.parse(textEditingControllerList[index].text);
    setPrice(index);
    subtotal = subtotal! + productsList[index].totalPrice!;
    update();
  }

  @override
  removeProduct(int index) {
    subtotal = subtotal! - productsList[index].totalPrice!;
    productsList.removeAt(index);
    update();
  }

  @override
  insertProduct(index, removedItem) {
    productsList.insert(index, removedItem);
    subtotal = subtotal! + productsList[index].totalPrice!;
    update();
  }

  @override
  setPrice(index) {
    productsList[index].totalPrice =
        productsList[index].finalPrice! * productsList[index].demandedQuantity!;
  }

  @override
  getSubtotal() {
    subtotal = 0;
    for (var product in productsList) {
      subtotal = subtotal! + product.totalPrice!;
    }
  }

  @override
  double getTotal() {
    return deliveryFee! + subtotal!;
  }

  @override
  goToShop(index) {
    Get.toNamed(AppRoute.shopDetailsPage, arguments: {
      "shopId": productsList[index].shopModel!.id,
      "shopName": productsList[index].shopModel!.name,
      "shopNameAr": productsList[index].shopModel!.nameAr
    });
  }

  @override
  goToCheckout() {
    Get.toNamed(AppRoute.checkout, arguments: {
      "products": productsList,
      "subtotal": subtotal,
      "deliveryFee": deliveryFee,
      "locationModel": orderModel?.locationModel,
      "orderId": orderModel?.id
    });
  }
}
