import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/order.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class PendingOrdersController extends GetxController {
  initialData();
  getPendingOrders();
  goToOrderDetails(index);
}

class PendingOrdersControllerImp extends PendingOrdersController {
  AppServices appServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;

  OrderData orderData = OrderData(Get.find());

  String? name;
  String? profilePicture;

  List<OrdersModel> ordersList = [];

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  @override
  initialData() async{
    name =
        "${appServices.sharedPreference.getString("first_name")} ${appServices.sharedPreference.getString("last_name")}";
    profilePicture = appServices.sharedPreference.getString("image");
    getPendingOrders();
  }

  @override
  getPendingOrders({String? url}) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderData
        .driverIndex("${await appServices.getToken()}", url: url);
    developer.log(
        "=============================== Controller shops ${await appServices.getToken()} ");
    developer
        .log("=============================== Controller shops $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response["status"] == 200) {
        ordersList.clear();
        List responseData = response["data"];
        ordersList.addAll(
            responseData.map((element) => OrdersModel.fromJson(element)));
        developer.log("$ordersList");
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  goToOrderDetails(index) async {
    var result = await Get.toNamed(AppRoute.pendingOrderDetails,
        arguments: {"orderModel": ordersList[index]});

    if (result == true) {
      ordersList.removeAt(index);
      update();
    }
  }
}
