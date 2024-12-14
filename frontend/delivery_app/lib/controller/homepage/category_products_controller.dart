import 'package:frontend/core/class/statusrequest.dart';
import 'package:get/get.dart';

abstract class CategoryProductsController extends GetxController{
  initialData();
  getCategoryProducts();
  setCategoryDetails(String name, int id);
}

class CategoryProductsControllerImp extends CategoryProductsController{
  StatusRequest statusRequest= StatusRequest.none;

  List productsList = [];
  String? categoryName;
  int? categoryId;

  @override
  initialData(){
    categoryName = "";
    categoryId = -1;
  }
  @override
  getCategoryProducts() async{

  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }
  
  @override
  setCategoryDetails(String name, int id) {
    categoryName = name;
    categoryId = id;
    if(categoryName != "" || categoryId != -1){
      productsList.clear();
      getCategoryProducts();
    }
    update();
  }
  
}