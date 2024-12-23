import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

abstract class CartPageController extends GetxController{
  initialData();
  getProduct();
  removeQuantity(int index);
  setQuantity(int value, int index);
  addQuantity(int index);
  setPrice(index);
  editCart();
  bool canPop();
  clearCart();
  double getSubtotal();
  double getTotal();
  removeProduct(int index);
  insertProduct(index, removedItem);
}

class CartpageControllerImp extends CartPageController {
  AppServices appServices = Get.find();

  List productsList = [];
  List<TextEditingController> textEditingControllerList = [];

  double? deliveryFree;
  double? subTotal;

  @override
  getProduct()async{
    String? cart = appServices.sharedPreference.getString("cart");
    if(cart == null){
      await appServices.sharedPreference.setString('cart', jsonEncode({"data" : []}));
    }
   else{
      Map cartJson = jsonDecode(cart);
      productsList.addAll(cartJson["data"]);
    }
  }

  @override
  initialData() {
    getProduct();
    for(var product in productsList){
      TextEditingController textEditingController = TextEditingController();
      textEditingController.text = product["demandedQuantity"].toString();
      textEditingControllerList.add(textEditingController);
    }
    deliveryFree = 20000.0;
    getSubtotal();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }
  
  @override
  removeQuantity(int index) {
    if(textEditingControllerList[index].text == ""){
      textEditingControllerList[index].text = productsList[index]["demandedQuantity"].toString();
    }
    else {
      int quantity = int.parse(textEditingControllerList[index].text);
      if(quantity != 1){
        quantity--;
        productsList[index]["demandedQuantity"] = quantity;
        textEditingControllerList[index].text = quantity.toString();
        setPrice(index);
      }
    }
    update();
  }
  
  @override
  addQuantity(int index) {
    if(textEditingControllerList[index].text == ""){
      textEditingControllerList[index].text = productsList[index]["demandedQuantity"].toString();
    }
    else {
      int quantity = int.parse(textEditingControllerList[index].text);
      if(quantity < productsList[index]["quantity"]){
        quantity++;
        productsList[index]["demandedQuantity"] = quantity;
        textEditingControllerList[index].text = quantity.toString();
        setPrice(index);
      }
    }
   
    update();
  }
  
  @override
  setQuantity(int value, int index) {
    if(value <= 1){
      textEditingControllerList[index].text = "1";
    }
    else if(value >= productsList[index]["quantity"]){
      textEditingControllerList[index].text = productsList[index]["quantity"].toString();
      
    }
    else {
      textEditingControllerList[index].text = value.toString();
    }
    productsList[index]["demandedQuantity"] = int.parse(textEditingControllerList[index].text);
    setPrice(index);
    update();
  }
  
  @override
  editCart() async{
    String cart = jsonEncode({"data" : productsList});
    await appServices.sharedPreference.setString("cart", cart);
    return true;
  }

  @override
  bool canPop(){
    editCart();
    return true;
  }
  
  @override
  setPrice(index) {
    productsList[index]["totalPrice"] = productsList[index]["price"] * productsList[index]["demandedQuantity"];
    if(productsList[index]["discount"] != 0){
      productsList[index]["totalPrice"] = productsList[index]["totalPrice"] * productsList[index]["discount"];
    }
  }


  
  @override
  clearCart() async{
    productsList = [];
    await appServices.sharedPreference.setString('cart', jsonEncode({"data" : []}));
    update();
  }
  
  @override
  double getSubtotal() {
    subTotal = 0;
    for(var product in productsList){
      subTotal = subTotal! + product["totalPrice"];
    }    
    return subTotal!;
  }
  
  @override
  double getTotal() {
    return deliveryFree! + subTotal!;
  }
  
  @override
  removeProduct(int index) {
    productsList.removeAt(index);
    update();
  }
  
  @override
  insertProduct(index, removedItem) {
    productsList.insert(index, removedItem);
    update();
  }

}