import 'package:get/get.dart';

class AppTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    "en" : {
      //Login
      "1" : "Welcome Back!",
      "2" : "Enter your details below",
      "3" : "Phone number",
      "4" : "Enter your phone number",
      "5" : "Password",
      "6" : "Enter your password",
      "7" : "Sign in",
      "8" : "FORGOT PASSWORD?",
      "9" : "New user?",
      "10" : "SIGN UP",

    },
    "ar" : {
      //تسجيل الدخول
      "1" : "أهلا بعودتك!",
      "2" : "أدخل بياناتك بالأسفل",
      "3" : "رقم الهاتف",
      "4" : "أدخل رفم الهاتف الخاص بك",
      "5" : "كلمة السر",
      "6" : "أدخل كلمة السر",
      "7" : "تسجيل الدخول",
      "8" : "نسيت كلمة السر؟",
      "9" : "مستخدم جديد؟",
      "10" : "إنشاء حساب",
    }
  };

}