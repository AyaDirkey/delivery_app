import 'dart:convert';
import 'package:frontend/controller/home/user/floating_action_button_controller.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/order.dart';
import 'package:frontend/data/model/location_model.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class CheckoutController extends GetxController {
  initialData();
  changePaymentMthod(String method);
  goToLocationPage();
  order();
  storeOrder();
}

class CheckoutControllerImp extends CheckoutController {
  OrderData orderData = OrderData(Get.find());
  AppServices appServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  FloatingActionButtonControllerImp floatingActionButtonController = Get.find();

  String? name;
  String? phone;
  LocationModel? location;
  String? paymentMethod;
  double? subtotal;
  double? deliveryFee;
  double? total;
  int? orderId;

  List<ProductModel> productsList = [];

  @override
  storeOrder() async {
    statusRequest = StatusRequest.loading;
    update();
    List orderProducts = [];
    for (var product in productsList) {
      orderProducts
          .add({"id": product.id, "quantity": product.demandedQuantity});
    }
    var response = await orderData.storeOrder(orderId, orderProducts,
        location!.toJson(), paymentMethod!, "${await appServices.getToken()}");
    developer.log("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response["status"] == 200) {
        // List responseData = response["data"];
        await appServices.sharedPreference
            .setString('cart', jsonEncode({"data": []}));
        floatingActionButtonController.setProductsCount(0);
        Get.offAllNamed(AppRoute.homePage);
      } else if (response["status"] == 0) {
        confirmDialog("check18", () async {
          await appServices.sharedPreference
              .setString('cart', jsonEncode({"data": []}));
          floatingActionButtonController.setProductsCount(0);
          Get.offAllNamed(AppRoute.cartPage);
        });
      }
    }
    update();
  }

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  @override
  initialData() {
    name =
        "${appServices.sharedPreference.getString("first_name")} ${appServices.sharedPreference.getString("last_name")}";
    phone = appServices.sharedPreference.getString("number");
    orderId = Get.arguments["orderId"];
    location = Get.arguments["locationModel"];
    if (location == null) {
      String? locationString =
          appServices.sharedPreference.getString("location");
      if (locationString != null) {
        Map locationMap = json.decode(locationString);
        location = LocationModel.fromJson(locationMap);
      }
    }

    paymentMethod = "cash";
    productsList = Get.arguments["products"];
    subtotal = Get.arguments["subtotal"];
    deliveryFee = Get.arguments["deliveryFee"];
    total = subtotal! + deliveryFee!;
  }

  @override
  changePaymentMthod(String method) {
    paymentMethod = method;
    update();
  }

  @override
  goToLocationPage() async {
    var result = await Get.toNamed(AppRoute.location, arguments: {
      'latitude': location?.latitude,
      'longitude': location?.longitude
    });
    if (result != null) {
      location = LocationModel();
      location!.city = result["city"];
      location!.street = result['street'];
      location!.latitude = result['latitude'];
      location!.longitude = result['longitude'];
      update();
    }
  }

  @override
  order() {
    if (paymentMethod == 'creditcard') {
      Get.toNamed(AppRoute.paymentPage, arguments: {
        "productsList": productsList,
        "locationModel": location,
        "orderId": orderId
      });
    } else {
      storeOrder();
    }
  }
}
