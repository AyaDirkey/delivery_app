import 'package:get/get.dart';

abstract class ShopProductsController extends GetxController{
  getProducts();
  initialData();
  
}

class ShopProductsControllerImp extends ShopProductsController {

  Map? shopDetails;
  List products = [];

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