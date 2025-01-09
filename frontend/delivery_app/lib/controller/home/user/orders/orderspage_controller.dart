import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/order.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class OrdersPageController extends GetxController{
  getOrders();
  goToOrderDetailsPage(int index);
}

class OrdersPageControllerImp extends OrdersPageController {
  OrderData orderData = OrderData(Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  AppServices appServices = Get.find();

  List<OrdersModel> ordersList = [];
 
  @override
  getOrders() async{
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderData.getOrders("${await appServices.getToken()}");
    developer.log("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      if(response["status"] == 200){
        ordersList.clear();
        List responseData = response["data"]["data"];
        ordersList.addAll(responseData.map((element) => OrdersModel.fromJson(element)));
      }
      else{
        statusRequest = StatusRequest.failure;
      }
    }
    update(); 
  }

  @override
  void onInit() {
    getOrders();
    super.onInit();
    
  }
  
  @override
  goToOrderDetailsPage(int index) {
    Get.toNamed(AppRoute.orderDetails, arguments: {
      "orderModel": ordersList[index]
    });
  }
}