import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/data/datasource/static/remote/home/categories.dart';
import 'package:get/get.dart';

abstract class CategoryProductsController extends GetxController{
  initialData();
  getCategoryProducts(); 
  setCategoryDetails(String name, int id);
}

class CategoryProductsControllerImp extends CategoryProductsController{
  StatusRequest statusRequest= StatusRequest.none;

  CategoriesData categoriesData = CategoriesData(Get.find());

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
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoriesData.showCategory("${categoryId!}");
    print("=============================== Controller category $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      productsList.addAll(response["data"]["products"]["data"]);
      print(productsList);
    }
    update();  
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