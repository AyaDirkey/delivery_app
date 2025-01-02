import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/order.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';

abstract class OrderDetailsController extends GetxController{
  showOrder();
}

class OrderDetailsControllerImp extends OrderDetailsController {
  OrderData orderData = OrderData(Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  AppServices appServices = Get.find();

  List<ProductModel> productsList = [];
  
  int? orderId;
  @override
  showOrder() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderData.showOrder(orderId!, "${await appServices.getToken()}");
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      if(response["status"] == 200){
        productsList.clear();
        List responseData = response["data"]["data"];
        productsList.addAll(responseData.map((element) => ProductModel.fromJson(element)));
      }
      else{
        statusRequest = StatusRequest.failure;
      }
    }
    update(); 
  }

  @override
  void onInit() {
    orderId = Get.arguments['orderId'];
    showOrder();
    super.onInit();
    
  }
}