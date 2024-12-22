//import 'package:firebase_core/firebase_core.dart';
//import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';



class AppServices extends GetxService {
  late SharedPreferences sharedPreference; 

  final storage = const FlutterSecureStorage();

  /*Future<void> _createNotificationChannel() async {
    final AndroidNotificationChannel channel = AndroidNotificationChannel(
      'default_channel', // id
      'Default Notifications', // name
      description: 'This is the default channel for notifications.',
      importance: Importance.high,
  );

    await FlutterLocalNotificationsPlugin().resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
  }*/

  Future<void> saveToken(String token) async {
    await storage.write(key: 'auth_token', value: token);
  }

  Future<String?> getToken() async {
    return await storage.read(key: 'auth_token');
  }
  
  Future <AppServices> init() async {
    /*await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyC-17vMJFg6xdKHHIGi17nj4XfFPgzdAGY", 
        appId: "1:674356340655:android:ca217e15edd7d531b5b15a", 
        messagingSenderId: "674356340655", 
        projectId: "delivery-c358b")      
    ); */
    
    sharedPreference = await SharedPreferences.getInstance();
    await sharedPreference.setString('cart', jsonEncode({"data" : []}));
    return this;
  }
}


initialServices() async{
  await Get.putAsync(() => AppServices().init());
}