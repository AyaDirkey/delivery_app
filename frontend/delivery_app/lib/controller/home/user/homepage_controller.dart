import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/categories.dart';
import 'package:frontend/data/datasource/static/remote/home/user.dart';
import 'package:frontend/data/model/page_model.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/data/model/shop_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class HomePageController extends GetxController {
  initialData();
  getCategories();
  setSelectedCategory(int index);
  checkSearch(String value);
  onSearch();
  search();
  changeSearchType(int type);
  goToShopDetailsPage(int index);
  goToPage(String url);
  goToNotificationPage();
  addNewNotification();
}

class HomePageControllerImp extends HomePageController {
  CategoriesData categoriesData = CategoriesData(Get.find());
  UserData userData = UserData(Get.find());

  AppServices appServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  ScrollController homePageSscrollController = ScrollController();

  TextEditingController? searchController;
  bool isSearching = false;

  List categoriesList = [];
  int? selectedCategory;

  List<ProductModel> productsSearch = [];
  List<ShopModel> shopsSearch = [];
  int searchType = 0;

  PageModel? pageModel;

  PageModel? categoryPageModel;
  ScrollController categoryScrollController = ScrollController();
  bool isLoadingMoreCategories = false;

  int? newNotificationCount;

  @override
  addNewNotification(){
    newNotificationCount ??= 0;
    newNotificationCount = newNotificationCount! + 1 ;
    update();
  }

  @override
  checkSearch(value) {
    if (value == "") {
      isSearching = false;
    }
    update();
  }

  @override
  onSearch() {
    if (searchController!.text != "") {
      isSearching = true;
      search();
    } else {
      isSearching = false;
    }
    update();
  }

  @override
  initialData() {
    getCategories();
    selectedCategory = -1;
    searchController = TextEditingController();
    categoryScrollController.addListener(_scrollListener);
    newNotificationCount = appServices.sharedPreference.getInt("new_notifications");
    newNotificationCount ??= 0;
  }

  @override
  setSelectedCategory(int index) {
    selectedCategory = index;
    update();
  }

  @override
  Future<void> getCategories({String? url}) async {
    if (url == null) {
      statusRequest = StatusRequest.loading;
    } else {
      isLoadingMoreCategories = true;
    }

    update();
    var response = await categoriesData.getCategories(url: url);
    //print("=============================== Controller categories $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (url == null) {
        categoriesList.clear();
      }
      categoryPageModel = PageModel.fromJson(response["data"]);
      categoriesList.addAll(response["data"]["data"]);
    } else {}

    isLoadingMoreCategories = false;
    update();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  @override
  void onClose() {
    categoryScrollController.removeListener(_scrollListener);
    categoryScrollController.dispose();
    super.onClose();
  }

  @override
  search({String? url}) async {
    update();
    statusRequest = StatusRequest.loading;
    update();
    var response = await userData.search(
        "${searchController?.text}", "${await appServices.getToken()}",
        url: url);
    developer
        .log("=============================== Controller search $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response["status"] == 200) {
        shopsSearch.clear();
        productsSearch.clear();

        pageModel = PageModel.fromJson(response["data"]["products"]);

        List productsData = response["data"]["products"]["data"];
        List shopsData = response["data"]["shops"]["data"];
        productsSearch.addAll(
            productsData.map((element) => ProductModel.fromJson(element)));
        shopsSearch
            .addAll(shopsData.map((element) => ShopModel.fromJson(element)));

        if (shopsSearch.isNotEmpty) {
          searchType = 1;
        } else if (productsSearch.isNotEmpty) {
          searchType = 2;
        } else {
          searchType = 0;
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    } else {}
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

  @override
  goToPage(String url) {
    search(url: url);
    update();
  }

  _scrollListener() {
    if (categoryScrollController.position.pixels ==
        categoryScrollController.position.maxScrollExtent) {
      if (categoryPageModel?.nextPageUrl != null && !isLoadingMoreCategories) {
        isLoadingMoreCategories = true;
        getCategories(url: categoryPageModel?.nextPageUrl); // Load next page
      }
    }
  }
  
  @override
  goToNotificationPage() async{
    Get.toNamed(AppRoute.notificationPage);
    newNotificationCount = 0;
    update();
  }
}
