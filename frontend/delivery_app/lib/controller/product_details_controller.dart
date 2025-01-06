import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:frontend/controller/floating_action_button_controller.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';

abstract class ProductDetailsController extends GetxController {
  initialData(ProductModel model);
  setQuantity(int value);
  addQuantity();
  removeQuantity();
  addToCart();
  clickAddButton();
  onImageChanged(int index);
  nextImage();
  goToShop();
}

class ProductDetailsControllerImp extends ProductDetailsController {
  AppServices appServices = Get.find();

  late TextEditingController quantityTextController;
  FloatingActionButtonControllerImp floatingActionButtonController = Get.find();

  ProductModel? productDetails;
  int? quantity;
  double? price;
  double? totalprice;

  late PageController pageImageController;
  var currentImage = 0.obs;

  @override
  onImageChanged(int index) {
    currentImage.value = index;
    update();
  }

  @override
  nextImage() {
    pageImageController.animateToPage(currentImage.value,
        duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
  }

  @override
  initialData(ProductModel model) {
    productDetails = model;
    quantity = 0;
      price = productDetails!.price! * (100 - productDetails!.discount!);
      totalprice = 0;
    quantityTextController.text = quantity.toString();
    pageImageController = PageController();
    update();
  }

  @override
  void onInit() {
    quantityTextController = TextEditingController();
    super.onInit();
  }

  @override
  addQuantity() {
    if (quantity! < productDetails!.quantity!) {
      quantity = quantity! + 1;
      totalprice = price! * quantity!;
      quantityTextController.text = quantity.toString();
    }
    update();
  }

  @override
  removeQuantity() {
    if (quantity != 0) {
      quantity = quantity! - 1;
      totalprice = price! * quantity!;
      quantityTextController.text = quantity.toString();
    }
    update();
  }

  @override
  setQuantity(int value) {
    if (value <= 0) {
      quantity = 0;
    } else if (value >= productDetails!.quantity!) {
      quantity = productDetails!.quantity!;
    } else {
      quantity = value;
    }
    totalprice = price! * quantity!;
    quantityTextController.text = quantity.toString();
    update();
  }

  @override
  Future<void> addToCart() async {
    String? cart = appServices.sharedPreference.getString("cart");
    if (cart == null) {
      await appServices.sharedPreference
          .setString('cart', jsonEncode({"data": []}));
    }
    Map cartJson = jsonDecode(cart!);
    if (cartJson['data'].length != 0) {
      for (int i = 0; i < cartJson['data'].length; i++) {
        // Here edit instead of name, id
        ProductModel model = ProductModel.fromJson(cartJson['data'][i]);
        if (model.id == productDetails!.id) {
          if (model.demandedQuantity! + quantity! > model.quantity!) {
            model.demandedQuantity = model.quantity!;
          } else {
            model.demandedQuantity =
                model.demandedQuantity! + quantity!;
          }
          model.totalPrice =
              model.demandedQuantity! * model.price!;
          model.totalPrice = model.totalPrice! * (100 - model.discount!);
          cartJson['data'][i] = model.toJson();
          await appServices.sharedPreference
              .setString("cart", jsonEncode(cartJson));
          return;
        }
      }
    }
    cartJson['data'].add(productDetails!.toJson());
    floatingActionButtonController.addProduct();
    await appServices.sharedPreference.setString("cart", jsonEncode(cartJson));
  }

  @override
  clickAddButton() {
    productDetails!.demandedQuantity = quantity;
    productDetails!.totalPrice = totalprice;
    addToCart();
  }

  @override
  goToShop() {
    Get.toNamed(AppRoute.shopDetailsPage, arguments: {
      "shopId": productDetails!.shopModel!.id,
      "shopName": productDetails!.shopModel!.name,
      "shopNameAr": productDetails!.shopModel!.nameAr
    });
  }
}
