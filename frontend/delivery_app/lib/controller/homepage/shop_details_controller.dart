import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/data/datasource/static/remote/home/categories.dart';
import 'package:frontend/data/model/shop_model.dart';
import 'package:get/get.dart';

abstract class ShopDetailsController extends GetxController{
  getProducts();
  initialData();
}

class ShopDetailsControllerImp extends ShopDetailsController {
  StatusRequest statusRequest = StatusRequest.none;

  //temporary
  CategoriesData categoriesData = CategoriesData(Get.find());

  ShopModel? shopDetails;
  List productsList = [];

  @override
  getProducts() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoriesData.showCategory("${shopDetails!.id!}");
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
    getProducts();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

}