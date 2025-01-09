import 'package:frontend/controller/home/user/floating_action_button_controller.dart';
import 'package:frontend/core/class/crud.dart';
import 'package:get/get.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(Crud());
    Get.put(FloatingActionButtonControllerImp());
  }
}