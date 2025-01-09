import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/user.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class FavoriteController extends GetxController{
  getFavorites();
  goToProductDetailsPage(int index);
  addFavorite(ProductModel product);
  removeFavorite(int productid);
}

class FavoriteControllerImp extends FavoriteController {
  UserData userData = UserData(Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  AppServices appServices = Get.find();

  Map<int, bool> isFavorite = {};

  List<ProductModel> productsList = [];
 
  @override
  getFavorites() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await userData.getFavorites("${await appServices.getToken()}");
    developer.log("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      productsList.clear();
      List responseData = response["data"];
      productsList.addAll(responseData.map((element) => ProductModel.fromJson(element)));
      developer.log("$productsList");
    }
    update(); 
  }

  @override
  void onInit() {
    getFavorites();
    super.onInit();
    
  }
  
  @override
  goToProductDetailsPage(int index) {
    Get.toNamed(AppRoute.productDetailsPage, arguments: {"productDetails": productsList[index]});
  }
  
   @override
  addFavorite(ProductModel product) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await userData.addFavorite(
      product.id!, "${await appServices.getToken()}");
    developer.log("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      productsList.add(product);
    }
    update();  
  }

  @override
  removeFavorite(int productid) async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await userData.removeFavorite(
      productid, "${await appServices.getToken()}");
    developer.log("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      productsList.removeWhere((element) => element.id == productid);
    }
    update();    
  }
}