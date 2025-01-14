import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/order.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

import 'package:url_launcher/url_launcher_string.dart';

abstract class OrderDetailsController extends GetxController {
  showOrder();
  cancelOrder();
  goToEditOrder();
  makingPhoneCall();
}

class OrderDetailsControllerImp extends OrderDetailsController {
  OrderData orderData = OrderData(Get.find());

  StatusRequest statusRequest = StatusRequest.none;
  AppServices appServices = Get.find();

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
        productsList.addAll(
            responseData.map((element) {
              ProductModel productModel = ProductModel.fromJson(element["product"]);
              productModel.demandedQuantity = element["quantity"];
              productModel.orderPrice = element["product_price"]?.toDouble();
              productModel.totalPrice = productModel.demandedQuantity! * productModel.finalPrice!;
              return productModel;
            }));
      orderModel = OrdersModel.fromJson(response["data"]["order"]);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    orderModel = Get.arguments['orderModel'];
    showOrder();
    super.onInit();
  }

  @override
  cancelOrder() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderData.cancelOrder(
        orderModel!.id!, "${await appServices.getToken()}");
    developer.log("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response["status"] == 200) {
        productsList.clear();
        bottomSnackBar(
          "Order Canceled", 
          "Order has been succefully canceled",
        );
         Get.offAllNamed(AppRoute.homePage);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }
  
  @override
  goToEditOrder() {
    Get.toNamed(AppRoute.editOrder, arguments: {
      "productsList": productsList,
      "orderModel": orderModel
    });
  }

  @override
  makingPhoneCall() async {
    try {
      await launchUrlString("tel://${orderModel?.userModel?.number}");
    } catch (e) {
      developer.log("$e");
    }
  }
}
