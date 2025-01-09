import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/shops.dart';
import 'package:frontend/data/model/page_model.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/data/model/shop_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class ShopDetailsController extends GetxController {
  getProducts();
  initialData();
  onImageChanged(int index);
  nextImage();
  goToPage(String url);
}

class ShopDetailsControllerImp extends ShopDetailsController {
  StatusRequest statusRequest = StatusRequest.none;

  AppServices appServices = Get.find();

  late PageController pageImageController;

  var currentImage = 0.obs;

  ShopsData shopsData = ShopsData(Get.find());

  int? shopId;
  late ShopModel shopDetails;
  List<ProductModel> productsList = [];

  PageModel? pageModel;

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
  Future<void> getProducts({String? url}) async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await shopsData.showShop(shopId!, "${await appServices.getToken()}", url: url);
    developer.log("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response["status"] == 200) {
        productsList.clear();

        pageModel = PageModel.fromJson(response["data"]["products"]);

        shopDetails = (ShopModel.fromJson(response["data"]["shop"]));
        List responseData = response["data"]["products"]["data"];
        productsList.addAll(
            responseData.map((element) => ProductModel.fromJson(element)));
      }
      else{
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  initialData() {
    shopId = Get.arguments["shopId"];
    pageImageController = PageController();
    shopDetails = ShopModel();
    shopDetails.name = Get.arguments["shopName"];
    shopDetails.nameAr = Get.arguments["shopNameAr"];
    getProducts();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }
  
  @override
  goToPage(String url) {
    getProducts(url: url);
    update();    
  }

}
