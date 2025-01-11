import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:frontend/controller/home/user/floating_action_button_controller.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/model/product_model.dart';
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
  getSubtotal();
  double getTotal();
  removeProduct(int index);
  insertProduct(int index, ProductModel removedItem);
  goToHomePage();
  goToCheckout();
  goToShop(index);
}

class CartpageControllerImp extends CartPageController {
  AppServices appServices = Get.find(); 
  FloatingActionButtonControllerImp floatingActionButtonController = Get.find();

  List<ProductModel> productsList = [];
  List<TextEditingController> textEditingControllerList = [];

  double? deliveryFee;
  double? subtotal;

  @override
  getProduct()async{
    String? cart = appServices.sharedPreference.getString("cart");
    if(cart == null){
      await appServices.sharedPreference.setString('cart', jsonEncode({"data" : []}));
    }
   else{
      Map cartJson = jsonDecode(cart);
      List dataList = cartJson["data"];
      productsList.addAll(dataList.map((element) => ProductModel.fromJson(element)));
    }
  }

  @override
  initialData() {
    getProduct();
    for(var product in productsList){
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
    if(textEditingControllerList[index].text == ""){
      textEditingControllerList[index].text = productsList[index].demandedQuantity.toString();
    }
    else {
      int quantity = int.parse(textEditingControllerList[index].text);
      if(quantity != 1){
        quantity--;
        productsList[index].demandedQuantity= quantity;
        textEditingControllerList[index].text = quantity.toString();
        setPrice(index);
        subtotal = subtotal! - productsList[index].finalPrice!; 
      }
    }
    update();
  }
  
  @override
  addQuantity(int index) {
    if(textEditingControllerList[index].text == ""){
      textEditingControllerList[index].text = productsList[index].demandedQuantity.toString();
    }
    else {
      int quantity = int.parse(textEditingControllerList[index].text);
      if(quantity < productsList[index].quantity!){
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
    if(value <= 1){
      textEditingControllerList[index].text = "1";
    }
    else if(value >= productsList[index].quantity!){
      textEditingControllerList[index].text = productsList[index].quantity.toString();
      
    }
    else {
      textEditingControllerList[index].text = value.toString();
    }
    productsList[index].demandedQuantity = int.parse(textEditingControllerList[index].text);
    setPrice(index);
    subtotal = subtotal! + productsList[index].totalPrice!; 
    update();
  }
  
  @override
  editCart() async{
    List dataList = []; 
    floatingActionButtonController.setProductsCount(productsList.length);
    dataList.addAll(productsList.map((element) => element.toJson()));
    String cart = jsonEncode({"data" : dataList});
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
    productsList[index].totalPrice = productsList[index].finalPrice! * productsList[index].demandedQuantity!;
  }


  
  @override
  clearCart() async{
    productsList = [];
    await appServices.sharedPreference.setString('cart', jsonEncode({"data" : []}));
    update();
  }
  
  @override
  getSubtotal() {
    subtotal = 0;
    for(var product in productsList){
      subtotal = subtotal! + product.totalPrice!;
    }    
  }
  
  @override
  double getTotal() {
    return deliveryFee! + subtotal!;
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
  goToHomePage() {
    Get.offAndToNamed(AppRoute.homePage);    
  }
  
  @override
  goToCheckout() {
    Get.toNamed(AppRoute.checkout, arguments: {
      "products" : productsList,
      "subtotal" : subtotal,
      "deliveryFee" : deliveryFee,
    });    
  }

   @override
  goToShop(index) {
    Get.toNamed(AppRoute.shopDetailsPage, arguments: {
      "shopId": productsList[index].shopModel!.id,
      "shopName": productsList[index].shopModel!.name,
      "shopNameAr": productsList[index].shopModel!.nameAr
    });
  }

}