import 'dart:convert';

import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/model/location_model.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:get/get.dart';

abstract class CheckoutController extends GetxController{
  initialData();
  changePaymentMthod(String method);
  goToLocationPage();
  order();
}
class CheckoutControllerImp extends CheckoutController{

  AppServices appServices = Get.find();

  String? name;
  String? phone;
  LocationModel? location;
  String? paymentMethod;
  double? subtotal;
  double? deliveryFee;
  double? total;

  List<ProductModel> productsList = [];
  
  @override
  void onInit() {
    initialData();
    super.onInit();
  }
  
  @override
  initialData() {
    name = "${appServices.sharedPreference.getString("first_name")} ${appServices.sharedPreference.getString("last_name")}";
    phone = appServices.sharedPreference.getString("number");
    String? locationString = appServices.sharedPreference.getString("location");
    if(locationString != null){
      Map locationMap = json.decode(locationString);
      location = LocationModel.fromJson(locationMap);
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
      'longitude': location?.longtitude
    });
    if(result != null){
      location = LocationModel();
      location!.city = result["city"];
      location!.street = result['street'];
      location!.latitude = result['latitude'];
      location!.longtitude = result['longitude'];
      update();
    }
  }
  
  @override
  order() {
    if(paymentMethod == 'creditcard'){
      Get.toNamed(AppRoute.paymentPage);
    }
    else{
      Get.offAllNamed(AppRoute.homePage);
    }
  }
}