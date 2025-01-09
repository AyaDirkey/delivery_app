import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/data/datasource/static/remote/home/shops.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;
import '../../../data/model/page_model.dart';

abstract class ShopsController extends GetxController {
  goToShopDetailsPage(int index);
  getShops();
  goToPage(String url);
}

class ShopsControllerImp extends ShopsController {
  ShopsData shopsData = ShopsData(Get.find());

  StatusRequest statusRequest = StatusRequest.none;

  List shopsList = [];

  PageModel? pageModel;

  @override
  Future<void> getShops({String? url}) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await shopsData.getShops(url: url);
    developer.log("=============================== Controller shops $response");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      shopsList.clear();
      pageModel = PageModel.fromJson(response["data"]);
      shopsList.addAll(response["data"]["data"]);
    } else {}
    update();
  }

  @override
  void onInit() {
    getShops();
    super.onInit();
  }

  @override
  goToShopDetailsPage(int index) {
    Get.toNamed(AppRoute.shopDetailsPage, arguments: {
      "shopId": shopsList[index]["id"],
      "shopName": shopsList[index]["name"],
      "shopNameAr": shopsList[index]["arabic_name"]
    });
  }
  
  @override
  goToPage(String url) {
    getShops(url: url);
    update();    
  }

}
