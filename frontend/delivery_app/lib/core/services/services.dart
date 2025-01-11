//import 'package:firebase_core/firebase_core.dart';
//import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:frontend/firebase_options.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:developer' as developer;


class AppServices extends GetxService {
  late SharedPreferences sharedPreference; 

  final storage = const FlutterSecureStorage();

  static FirebaseMessaging messaging = FirebaseMessaging.instance;

  Future<void> saveToken(String token) async {
    await storage.write(key: 'auth_token', value: token);
  }

  Future<String?> getToken() async {
    return await storage.read(key: 'auth_token');
  }
  
  Future <AppServices> init() async {
    sharedPreference = await SharedPreferences.getInstance();

    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    await messaging.requestPermission();
    String? fcmToken = await messaging.getToken();
    developer.log("FCM TOKEN $fcmToken");
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
    FirebaseMessaging.onMessage.listen((RemoteMessage message){
      // show local notification
      
    });
    return this;
  }
 
  static Future<void> handleBackgroundMessage(RemoteMessage message) async{
  }
}


initialServices() async{
  await Get.putAsync(() => AppServices().init());
}