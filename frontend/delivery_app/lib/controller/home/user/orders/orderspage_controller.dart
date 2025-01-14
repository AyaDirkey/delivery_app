import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/order.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:frontend/data/model/page_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class OrdersPageController extends GetxController{
  getOrders();
  goToOrderDetailsPage(int index);
  showRecievedOrders();
  goToPage(String url);
}

class OrdersPageControllerImp extends OrdersPageController {
  OrderData orderData = OrderData(Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  AppServices appServices = Get.find();

  List<OrdersModel> ordersList = [];
  
  List<OrdersModel> recievedOrdersList = [];

  bool showRecieved = false;
  PageModel? pageModel;
  
  @override
  getOrders({String? url}) async{
    statusRequest = StatusRequest.loading;
    update();
    // ignore: prefer_typing_uninitialized_variables
    var response;
    if(showRecieved){
      response = await orderData.orderHistory("${await appServices.getToken()}", url: url);
    }
    else{
      response = await orderData.getOrders("${await appServices.getToken()}", url: url);
    }
    developer.log("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if(statusRequest == StatusRequest.success){
      if(response["status"] == 200){
        ordersList.clear();
        pageModel = PageModel.fromJson(response["data"]);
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
  
  @override
  showRecievedOrders() {
    showRecieved = ! showRecieved;
    getOrders();
    update();
  }

  @override
  goToPage(String url) {
    getOrders(url: url);
    update();    
  }
}