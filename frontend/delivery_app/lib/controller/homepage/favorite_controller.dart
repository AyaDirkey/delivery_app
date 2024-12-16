import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/favorite.dart';
import 'package:get/get.dart';

abstract class FavoriteController extends GetxController{
  addFavorite(int productid);
  removeFavorite(int productid);
}
class FavoriteControllerImp extends FavoriteController {
  FavoriteData favoriteData = FavoriteData(Get.find());

  AppServices appServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  Map<int, bool> isFavorite = {};

  setFavorite(int id, bool val) {
    isFavorite[id] = val; 
    update();
  }

  @override
  addFavorite(int productid) async {
    statusRequest = StatusRequest.loading;
    update();
    
    var response = await favoriteData.addFavorite(
      appServices.sharedPreference.getInt("user_id")!, productid, "${await appServices.getToken()}");
    print("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      Get.rawSnackbar(
            title: "notification",
            messageText: const Text("Product Added to Favorite"));
    }
    update();  
  }

  @override
  removeFavorite(int productid) async{
    statusRequest = StatusRequest.loading;
    update();
    
    var response = await favoriteData.removeFavorite(
      appServices.sharedPreference.getInt("user_id")!, productid, "${await appServices.getToken()}");
    print("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      Get.rawSnackbar(
            title: "notification",
            messageText: const Text("Product Removed from Favorite"));
    }
    update();
  }

}
