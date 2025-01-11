import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

import 'package:get/get_core/src/get_main.dart';

requestPermissionNotification()async {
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

fcmConfig(){
  FirebaseMessaging.onMessage.listen((message) {
    developer.log("**********Notifivation*****************");
    developer.log("${message.notification?.title}");
    developer.log("${message.notification?.body}");
    FlutterRingtonePlayer().playNotification();
    Get.snackbar(message.notification!.title!, message.notification!.body!);
  });
}