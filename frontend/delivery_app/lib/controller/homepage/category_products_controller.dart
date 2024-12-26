import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/categories.dart';
import 'package:frontend/data/model/categories_model.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';

abstract class CategoryProductsController extends GetxController{
  initialData();
  getCategoryProducts(); 
  setCategoryDetails(CategoriesModel? category);
}

class CategoryProductsControllerImp extends CategoryProductsController{
  StatusRequest statusRequest= StatusRequest.none;

  CategoriesData categoriesData = CategoriesData(Get.find());
  AppServices appServices = Get.find();
  
  List<ProductModel> productsList = [];
  CategoriesModel? categoriesModel;

  @override
  initialData(){
  }

  @override
  getCategoryProducts() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoriesData.showCategory(categoriesModel!.id!,"${await appServices.getToken()}");
    print("=============================== Controller category $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      List responseData = response["data"]["products"]["data"];
      productsList.addAll(responseData.map((element) => ProductModel.fromJson(element)));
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
  setCategoryDetails(CategoriesModel? category) {
    categoriesModel = category;
    if(categoriesModel != null){
      productsList.clear();
      getCategoryProducts();
    }
    update();
  }

}