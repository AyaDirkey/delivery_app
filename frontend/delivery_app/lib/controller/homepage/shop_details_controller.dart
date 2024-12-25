import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/shops.dart';
import 'package:frontend/data/model/shop_model.dart';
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

  ShopModel? shopDetails;
  List productsList = [];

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
    var response = await shopsData.showShop(shopDetails!.id!, "${await appServices.getToken()}");
    print("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      productsList.addAll(response["data"]["products"]["data"]);
      print(productsList);
    }
    update();  
  }
  
  @override
  initialData() {
    shopDetails = Get.arguments["shopDetails"];
    pageImageController = PageController();
    getProducts();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

}