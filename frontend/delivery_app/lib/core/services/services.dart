import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppServices extends GetxService {
  late SharedPreferences sharedPreference; 

  Future <AppServices> init() async {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyC-17vMJFg6xdKHHIGi17nj4XfFPgzdAGY", 
        appId: "1:674356340655:android:ca217e15edd7d531b5b15a", 
        messagingSenderId: "674356340655", 
        projectId: "delivery-c358b")      
    );
    sharedPreference = await SharedPreferences.getInstance();
    return this;
  }
}

initialServices() async{
  await Get.putAsync(() => AppServices().init());
}