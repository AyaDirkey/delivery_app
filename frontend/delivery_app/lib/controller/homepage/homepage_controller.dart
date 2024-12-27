import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/categories.dart';
import 'package:frontend/data/datasource/static/remote/home/shops.dart';
import 'package:get/get.dart';

abstract class HomePageController extends GetxController {
  initialData();
  getCategories();
  setSelectedCategory(int index);

}

class HomePageControllerImp extends HomePageController {
  CategoriesData categoriesData = CategoriesData(Get.find()); 
  ShopsData shopsData = ShopsData(Get.find()); 

  AppServices appServices = Get.find();

  StatusRequest statusRequest= StatusRequest.none;

  TextEditingController? searchController;


  List categoriesList = [];
  int? selectedCategory;

  @override
  initialData(){
    getCategories();
    selectedCategory = -1;
    searchController = TextEditingController();
  }

   @override
  setSelectedCategory(int index) {
    selectedCategory = index;
    update();
  }

  @override
  Future<void> getCategories() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoriesData.getCategories();
    //print("=============================== Controller categories $response ");
    statusRequest = handlingData(response);
      if(statusRequest == StatusRequest.success){
        categoriesList.clear();
        categoriesList.addAll(response["data"]["data"]);
        print(categoriesList);
      }
      else {
      }
      update();
  }

  @override
  void onInit() {
    
    initialData();
    super.onInit();
  }
  
 
  


}