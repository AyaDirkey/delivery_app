import 'package:frontend/core/class/statusrequest.dart';
import 'package:get/get.dart';

abstract class ShopProductsController extends GetxController{
  getProducts();
  initialData();
  
}

class ShopProductsControllerImp extends ShopProductsController {
  StatusRequest statusRequest = StatusRequest.none;

  Map? shopDetails;
  List productsList = [];

  @override
  getProducts() async{
    
  }
  
  @override
  initialData() {
    shopDetails = Get.arguments["shopsList"];
    getProducts();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

}