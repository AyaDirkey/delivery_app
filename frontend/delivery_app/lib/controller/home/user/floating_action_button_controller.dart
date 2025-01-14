import 'dart:convert';

import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

abstract class FloatingActionButtonController extends GetxController{
  initialData();
  setProductsCount(int value);
  addProduct();
  removeProduct();
}

class FloatingActionButtonControllerImp extends FloatingActionButtonController{
  AppServices appServices = Get.find();

  int productsCount = 0;

  @override
  void onInit() {
    initialData();
    super.onInit();
  }
  
  @override
  setProductsCount(int value) {
    productsCount = value;
    update();
  }
  
  @override
  addProduct() {
    productsCount = productsCount + 1;
    update();
  }
  
  @override
  removeProduct() {
    productsCount = productsCount - 1;
    update();
  }
  
  @override
  initialData() async{
    String? cart = appServices.sharedPreference.getString("cart");
    if (cart == null) {
      cart = jsonEncode({"data": []});
      await appServices.sharedPreference
          .setString('cart', jsonEncode(cart));
      
    }
    else{
      Map cartJson = jsonDecode(cart);
      productsCount = cartJson['data'].length;
    }
    
  }
}