import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/categories.dart';
import 'package:frontend/data/datasource/static/remote/home/user.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/data/model/shop_model.dart';
import 'package:get/get.dart';

abstract class HomePageController extends GetxController {
  initialData();
  getCategories();
  setSelectedCategory(int index);
  checkSearch(String value);
  onSearch();
  search();
  changeSearchType(int type);
  goToShopDetailsPage(int index);
}

class HomePageControllerImp extends HomePageController {
  CategoriesData categoriesData = CategoriesData(Get.find()); 
  UserData userData = UserData(Get.find());

  AppServices appServices = Get.find();

  StatusRequest statusRequest= StatusRequest.none;

  TextEditingController? searchController;
  bool isSearching = false;

  List categoriesList = [];
  int? selectedCategory;

  List<ProductModel> productsSearch = [];
  List<ShopModel> shopsSearch = [];
  int searchType = 0;

  @override
  checkSearch(value){
    if(value == ""){
      isSearching = false;
    }
    update();
  }

  @override
  onSearch(){
    if(searchController!.text != ""){
      isSearching = true;
      search();
    }
    else{
      isSearching = false;
    }
    update();
  }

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
  
  @override
  search() async{
    statusRequest = StatusRequest.loading;
      update();
      var response = await userData.search("${searchController?.text}", "${await appServices.getToken()}");
      print("=============================== Controller categories $response ");
      statusRequest = handlingData(response);
        if(statusRequest == StatusRequest.success){
          shopsSearch.clear();
          productsSearch.clear();
          List productsData = response["data"]["products"]["data"];
          List shopsData = response["data"]["shops"]["data"];
          productsSearch.addAll(productsData.map((element) => ProductModel.fromJson(element)));
          shopsSearch.addAll(shopsData.map((element) => ShopModel.fromJson(element)));
          
          if(shopsSearch.isNotEmpty){
            searchType = 1;
          }
          else if(productsSearch.isNotEmpty){
            searchType = 2;
          }
          else{
            searchType = 0;
            
          }
        }
        else {
        }
        update();
  }
  
  @override
  changeSearchType(int type) {
    searchType = type;
    update();
  }
  
 @override
  goToShopDetailsPage(int index) {
    Get.toNamed(AppRoute.shopDetailsPage, arguments: {
      "shopId": shopsSearch[index].id,
      "shopName": shopsSearch[index].name,
      "shopNameAr": shopsSearch[index].nameAr
    });
  }
  


}