import 'package:frontend/data/model/orders_model.dart';
import 'package:get/get.dart';

abstract class PedningOrderDetailsController extends GetxController{

}

class PedningOrderDetailsControllerImp extends PedningOrderDetailsController{

  OrdersModel? orderModel;

  @override
  void onInit() {
    super.onInit();
    orderModel = Get.arguments["orderModel"];
  }
}