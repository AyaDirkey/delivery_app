import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/myfavorite.dart';
import 'package:get/get.dart';

abstract class FavoritePageController extends GetxController{
  getFavorites();
}

class FavoritePageControllerImp extends FavoritePageController {
  MyfavoriteData myfavoriteData = MyfavoriteData(Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  AppServices appServices = Get.find();

  List productsList = [];

  @override
  getFavorites() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await myfavoriteData.getData("${await appServices.getToken()}");
    print("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      productsList.addAll(response["data"]);
      print(productsList);
    }
    update(); 
  }

  @override
  void onInit() {
    getFavorites();
    super.onInit();
    
  }

}