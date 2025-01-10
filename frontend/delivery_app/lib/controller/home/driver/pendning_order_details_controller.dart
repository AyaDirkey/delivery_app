import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/order.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class PendningOrderDetailsController extends GetxController {
  showOrder();
  declineOrder();
  acceptOrder();
}

class PendningOrderDetailsControllerImp extends PendningOrderDetailsController {
  StatusRequest statusRequest = StatusRequest.none;
  AppServices appServices = Get.find();
  OrderData orderData = OrderData(Get.find());
  List<ProductModel> productsList = [];
  OrdersModel? orderModel;

  @override
  showOrder() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderData.showOrder(
        orderModel!.id!, "${await appServices.getToken()}");
    developer.log("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response["status"] == 200) {
        productsList.clear();
        List responseData = response["data"]["order"]["break_table"];
        productsList.addAll(responseData.map((element) {
          ProductModel productModel = ProductModel.fromJson(element["product"]);
          productModel.demandedQuantity = element["quantity"];
          productModel.orderPrice = element["product_price"]?.toDouble();
          productModel.totalPrice =
              productModel.demandedQuantity! * productModel.finalPrice!;
          return productModel;
        }));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    super.onInit();
    orderModel = Get.arguments["orderModel"];
    showOrder();
  }

  @override
  declineOrder() {
    Get.back(result: true);
  }

  @override
  acceptOrder() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderData.showOrder(
        orderModel!.id!, "${await appServices.getToken()}");
    developer.log("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response["status"] == 200) {
        productsList.clear();
        List responseData = response["data"]["order"]["break_table"];
        productsList.addAll(responseData.map((element) {
          ProductModel productModel = ProductModel.fromJson(element["product"]);
          productModel.demandedQuantity = element["quantity"];
          productModel.orderPrice = element["product_price"]?.toDouble();
          productModel.totalPrice =
              productModel.demandedQuantity! * productModel.finalPrice!;
          return productModel;
        }));
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }
}
