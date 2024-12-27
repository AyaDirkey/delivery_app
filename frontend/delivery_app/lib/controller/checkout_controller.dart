import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';

abstract class CheckoutController extends GetxController{
  initialData();
  changePaymentMthod(String method);
}
class CheckoutControllerImp extends CheckoutController{

  AppServices appServices = Get.find();

  String? name;
  String? phone;
  String? city;
  String? street;
  double? longitude;
  double? langitude;
  String? paymentMethod;
  
  @override
  void onInit() {
    initialData();
    super.onInit();
  }
  
  @override
  initialData() {
    name = "${appServices.sharedPreference.getString("first_name")} ${appServices.sharedPreference.getString("last_name")}";
    phone = appServices.sharedPreference.getString("number");
    longitude = 96.227005;
    langitude = -168.769373;
    city = "West Marquis";
    street = "Hane Avenue";
    paymentMethod = "cash";
  }
  
  @override
  changePaymentMthod(String method) {
    paymentMethod = method;
    update();
  }
}