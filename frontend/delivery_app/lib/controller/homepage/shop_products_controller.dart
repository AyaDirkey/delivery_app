import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/data/datasource/static/remote/home/products.dart';
import 'package:get/get.dart';

abstract class ShopProductsController extends GetxController{
  getProducts();
  initialData();
  
}

class ShopProductsControllerImp extends ShopProductsController {
  StatusRequest statusRequest = StatusRequest.none;

  //temporary
  ProductsData productsData = ProductsData(Get.find());

  Map? shopDetails;
  List productsList = [];

  @override
  getProducts() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await productsData.getData();
    print("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      productsList.addAll(response["data"]["data"]);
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