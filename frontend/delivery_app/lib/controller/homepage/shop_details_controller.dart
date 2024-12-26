import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/shops.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';

abstract class ShopDetailsController extends GetxController{
  getProducts();
  initialData();
  onImageChanged(int index);
  nextImage();
}

class ShopDetailsControllerImp extends ShopDetailsController {
  StatusRequest statusRequest = StatusRequest.none;

  AppServices appServices = Get.find();

  late PageController pageImageController;

  var currentImage = 0.obs;

  ShopsData shopsData = ShopsData(Get.find());

  int? shopId;
  Map shopDetails = {};
  List<ProductModel> productsList = [];

  @override
  onImageChanged(int index) {
    currentImage.value = index;
    update();
  }

  @override
  nextImage(){
    pageImageController.animateToPage(currentImage.value,
          duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
  }

  @override
  getProducts() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await shopsData.showShop(shopId!, "${await appServices.getToken()}");
    print("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      shopDetails = (response["data"]["shop"]);
      List responseData = response["data"]["products"]["data"];
      productsList.addAll(responseData.map((element) => ProductModel.fromJson(element)));
      print(productsList);
    }
    update();  
  }
  
  @override
  initialData() {
    shopId = Get.arguments["shopId"];
    pageImageController = PageController();
    getProducts();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

}