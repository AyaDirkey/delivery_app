import 'dart:convert';

import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';

abstract class ProductDetailsController extends GetxController {
  initialData(ProductModel model);
  addQuantity();
  removeQuantity();
  addToCart();
  clickAddButton();
}

class ProductDetailsControllerImp extends ProductDetailsController {
  
  AppServices appServices = Get.find();

  ProductModel? productDetails;
  int? quantity;
  double? price;
  double? fullprice;

  @override
  initialData(ProductModel model) {
    productDetails = model;
    quantity = 0;
    if(productDetails!.discount != 0){
      price = productDetails!.price! * productDetails!.discount!;
      fullprice = 0;
    }
    else {
      price = productDetails!.price!;
      fullprice = 0;
    }
    
    update();
  }

 @override
  void onInit() {
    super.onInit();
  }
  
  @override
  addQuantity() {
     if(quantity! <= productDetails!.quantity!){
      quantity = quantity! + 1;
      fullprice = price! * quantity!;
    }
    update();
  }
  
  @override
  removeQuantity() {
    if(quantity != 0){
      quantity = quantity! - 1;
      fullprice = price! * quantity!;
    }
    update();
  }

  @override
  Future<void> addToCart() async {
   String? cart = appServices.sharedPreference.getString("cart");
   Map cartJson = jsonDecode(cart!);
   if(cartJson['data'].length != 0 ){
    for (var product in cartJson['data']) {
      // Here edit instead of name, id
      if (product['name'] == productDetails!.name) {
        product['demandedQuantity'] = product['demandedQuantity'] + quantity;
        await appServices.sharedPreference.setString("cart", jsonEncode(cartJson));
        return;
      }
    }
   }
    cartJson['data'].add(productDetails!.toJson());
    await appServices.sharedPreference.setString("cart", jsonEncode(cartJson));
  }
  
  @override
  clickAddButton() {
    productDetails!.demandedQuantity = quantity;
    addToCart();
  }
}