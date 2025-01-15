import 'dart:convert';

import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/model/notification_model.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:get/get.dart';

abstract class NotificationController extends GetxController {
  addNotification(String notification);
  dismissNotification(int index);
  getNotifications();
  saveChanges();
  goToOrderDetailsPage(index);
}

class NotificationControllerImp extends NotificationController {
  AppServices appServices = Get.find();

  List<NotificationModel> notifications = [];
  
  @override
  void addNotification(String notification) {
    // notifications.add(notification);
  }

  @override
  void dismissNotification(int index) {
    notifications.removeAt(index);
    update();
  }

  @override
  getNotifications() async {
    String? notifString =
        appServices.sharedPreference.getString("notifications");
    if (notifString == null) {
      notifString = jsonEncode([]);
      await appServices.sharedPreference
          .setString('notifications', notifString);
    } else {
      List dataList = jsonDecode(notifString);
      notifications.addAll(
          dataList.map((element) => NotificationModel.fromJson(element)));
    }
    notifications = List<NotificationModel>.from(notifications.reversed);
    // await appServices.sharedPreference
    //       .setString('notifications', jsonEncode([]));
  }

  @override
  void onInit() {
    getNotifications();
    super.onInit();
  }

  @override
  saveChanges() async {
    await appServices.sharedPreference.setString(
        'notifications',
        jsonEncode(notifications.map((element) {
          element.isNew = false;
          return element.toJson(); // Ensure to return the result of toJson()
        }).toList()) // Convert the mapped iterable to a list before encoding
        );
    appServices.sharedPreference.setInt("new_notifications", 0);
    return true;
  }

  @override
  goToOrderDetailsPage(index){
    OrdersModel orderModel = OrdersModel();
        orderModel.id = int.parse(notifications[index].messagedata?["order_id"]);
        Get.toNamed(AppRoute.orderDetails,
            arguments: {"orderModel": orderModel});
      }
}
