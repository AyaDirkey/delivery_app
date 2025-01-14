import 'dart:convert';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:frontend/controller/home/user/homepage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/core/shared/box_shadow.dart';
import 'package:frontend/data/model/notification_model.dart';
import 'package:frontend/data/model/orders_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

requestPermissionNotification() async {
  await FirebaseMessaging.instance.requestPermission(
    alert: true,
    announcement: false,
    badge: true,
    carPlay: false,
    criticalAlert: false,
    provisional: false,
    sound: true,
  );
}

fcmConfig() {
  AppServices appServices = Get.find();

  FirebaseMessaging.onMessage.listen((message) {
    developer.log("**********Notifivation*****************");
    developer.log("${message.notification?.title}");
    developer.log("${message.notification?.body}");
    developer.log("${message..data}");
    developer.log("************MESSAGE DATA********${message.data}");
    FlutterRingtonePlayer().playNotification();
    Get.snackbar(message.notification!.title!, message.notification!.body!,
        duration: const Duration(seconds: 5),
        isDismissible: true,
        dismissDirection: DismissDirection.horizontal,
        snackStyle: SnackStyle.FLOATING,
        icon: const Icon(
          Icons.notification_add,
          color: AppColor.primaryColor,
        ),
        backgroundColor: AppColor.tileColor,
        // barBlur: 5
        // borderColor: AppColor.primaryColor
        titleText: Text(
          message.notification!.title!,
          style: Theme.of(Get.context!).textTheme.titleSmall,
        ),
        messageText: Text(
          message.notification!.body!,
          style: Theme.of(Get.context!).textTheme.bodySmall,
        ),
        boxShadows: [appBoxShadow()], onTap: (value) {
      if (message.data["order_id"] != null) {
        OrdersModel orderModel = OrdersModel();
        orderModel.id = int.parse(message.data["order_id"]);
        Get.toNamed(AppRoute.orderDetails,
            arguments: {"orderModel": orderModel});
      }
    });

    String? notifString =
        appServices.sharedPreference.getString("notifications");
    if (notifString == null) {
      notifString = jsonEncode([]);
      appServices.sharedPreference.setString('notifications', notifString);
    }

    NotificationModel notificationModel = NotificationModel.fromJson({
      "title": message.notification!.title!,
      "body": message.notification!.body!,
      "is_new": true,
      "messagedata": message.data,
      "created_at": DateTime.now().toIso8601String(),
    });
    List notifJson = jsonDecode(notifString);
    notifJson.add(notificationModel.toJson());
    appServices.sharedPreference
        .setString("notifications", jsonEncode(notifJson));

    int? newNotificationCount =
        appServices.sharedPreference.getInt("new_notifications");
    newNotificationCount ??= 0;
    newNotificationCount = newNotificationCount + 1;
    appServices.sharedPreference
        .setInt("new_notifications", newNotificationCount);

    try {
      HomePageControllerImp controller = Get.find();
      controller.addNewNotification();
    } catch (_) {}
  });
}
