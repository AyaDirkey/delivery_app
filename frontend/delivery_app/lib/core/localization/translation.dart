import 'package:get/get.dart';

class AppTranslation extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    "en" : {
      "cancel" : "Cancel",
      "confirm" : "Confirm",
      "warning" : "Warning",
      "undo" : "UNDO",
      "off" : "OFF",
      "syp" : "SYP",

      //onboaridng
      "onboaridng1" : "All your favourite",
      "onboaridng2" : "Order from the best local shops with easy, on-demand delivery.",
      "onboaridng3" : "Get your order on time",
      "onboaridng4" : "Experience hassle-free delivery with precision timing. Track your orders in real-time and trust us to get your items to your doorstep exactly when you need them!",
      "onboaridng5" : "ٌRight to Your Place!",
      "onboaridng6" : "We can accurately estimate delivery times and ensure that your orders arrive when you need them.",
      "onboarding7" : "Continue",
      "onboarding8" : "Share Location",

      //map
      "map1" : "Search Place...",
      "map2" : "Confirm",
      "map3" : "Skip",

      //Login
      "login1" : "Welcome Back!",
      "login2" : "Enter your details below",
      "login3" : "Phone number",
      "login4" : "Enter your phone number",
      "login5" : "Password",
      "login6" : "Enter your password",
      "login7" : "Sign in",
      "login8" : "FORGOT PASSWORD?",
      "login9" : "New user?",
      "login10" : "SIGN UP",
      "login11" : "Email",
      "login12" : "ُEnter your email address",
      "login13" : "Phone",

      //sign up
      "signup1" : "Let's get started",
      "signup2" : "We will send you 4 digit verification code",
      "signup3" : "Re enter your password",
      "signup4" : "Confirm password",
      "signup5" : "Generate OTP",
      "signup6" : "Joined us before?",
      "signup7" : "Sign In",
      "signup8" : "First name",
      "signup9" : "Enter your first name",
      "signup10" : "Last name",
      "signup11" : "Enter your last name",
      "signup12" : "Your account has successfully been created",

      //forgot password
      "forgotpass1" : "Recover Your Account",
      "forgotpass2" :"Please Enter Your Email Address To Recive A verification code",
      "forgotpass3" : "Send Verification Code",
      "forgotpass4" : "Reset Password",
      "forgotpass5" : "Please Enter Your New Password",
      "forgotpass6" : "Confirm",
      "forgotpass7" : "Your password has been successfully modified",
      "successpage1" : "You are ready to go!",
      "successpage2" : "Continue",

      //otp veri,fication 
      "otp1" : "OTP Verification",
      "otp2" : "Enter the OTP sent to your email",
      "otp3" : "Didn't recieve code?",
      "otp4" : "RESEND",

      //homepage
      "hp1" : "Search for a Product or Shop...",
      "hp2" : "Order from",
      "hp3" : "different shops",
      "hp4" : "Add",
      "hp5" : "Visit Shop",
      "hp6" : "has been added to the cart successfully!",
      "hp7" : "Subtotal",
      "hp8" : "Delivery fee",
      "hp9" : "Total",
      "hp10" : "Go to Checkout",
      "hp11": "Cart",
      "hp12": "Your Cart is Empty",
      "hp13": "Go to Menu",
      "hp14" : "Are you sure you want to clear your cart?",
      "hp15" : "has been deleted",
      "hp16" : "Favorite",
      "hp17" : "All your favorite products in one place",
      "hp18" : "image not found",
      "hp19" : "Checkout",
      "hp20" : "",
      "hp21" : "",

      //bottom app bar
      "ba1" : "Home",
      "ba2" : "Fav",
      "ba3" : "Order",
      "ba4" : "Account",

    },
    "ar" : {
      "cancel": "إلغاء",
      "confirm": "تأكيد",
      "warning": "تحذير",
      "undo" : "تراجع",
      "off" : "تخفيض",
      "syp" : "ل.س",

      //onboaridng
      "onboaridng1" : "كل ماهو مفضل لديك",
      "onboaridng2" : "اطلب من أفضل المتاجر المحلية مع خدمة التوصيل السهلة حسب الطلب.",
      "onboaridng3" : "احصل على طلبك في الوقت المحدد",
      "onboaridng4" : "استمتع بتسليم سلس مع توقيت دقيق. تتبع طلباتك في الوقت الفعلي وثق بنا لتوصيل منتجاتك إلى باب منزلك بالضبط عندما تحتاجها!",
      "onboaridng5" : "مباشرة إليك!",
      "onboaridng6" : "يمكننا تقدير أوقات التسليم بدقة والتأكد من وصول طلباتك عندما تحتاجها.",
      "onboarding7" : "تابع",
      "onboarding8" : "مشاركة الموقع",

      //خريطة
      "map1" : "ابحث عن مكان...",
      "map2" : "موافق",
      "map3" : "تجاهل",

      //تسجيل الدخول
      "login1" : "أهلا بعودتك!",
      "login2" : "أدخل بياناتك بالأسفل",
      "login3" : "رقم الهاتف",
      "login4" : "أدخل رفم الهاتف الخاص بك",
      "login5" : "كلمة السر",
      "login6" : "أدخل كلمة السر",
      "login7" : "تسجيل الدخول",
      "login8" : "نسيت كلمة السر؟",
      "login9" : "مستخدم جديد؟",
      "login10" : "إنشاء حساب",
      "login11" : "البريد إلكتروني",
      "login12" : "ُدخل عنوان بريدك الإلكتروني",
      "login13" : "رقم الهاتف",

      //انشاء حساب
      "signup1" : "دعونا نبدأ",
      "signup2" : "سوف نرسل لك رمز التحقق المكون من 4 أرقام",
      "signup3" : "أعد إدخال كلمة المرور",
      "signup4" : "تأكيد كلمة المرور",
      "signup5" : "توليد رمز التحقق",
      "signup6" : "انضممت إلينا سابقاً؟",
      "signup7" : "تسجيل الدخول",
      "signup8": "الاسم الأول",
      "signup9": "أدخل اسمك الأول",
      "signup10": "اسم العائلة",
      "signup11": "أدخل اسم عائلتك",
      "signup12" : "تم إنشاء حسابك بنجاح",

      //forgot password
      "forgotpass1" : "استرجاع حسابك",
      "forgotpass2" : "يرجى إدخال عنوان بريدك الإلكتروني لاستلام رمز التحقق",
      "forgotpass3" : "إرسال رمز التحقق",
      "forgotpass4" : "إعادة تعيين كلمة المرور",
      "forgotpass5" : "يرجى إدخال كلمة المرور الجديدة",
      "forgotpass6" : "تأكيد",
      "forgotpass7" : "تم تعديل كلمة مرورك بنجاح",
      "successpage1" : "أنت مستعد للبدء!",
      "successpage2" : "متابعة",

      //otp verification
      "otp1" : "رمز التحقق",
      "otp2" : "أدخل رمز التحقق المرسل إلى بريدك الالكتروني",
      "otp3" : "لم تستلم الرمز؟",
      "otp4" : "إعادة الإرسال",


      //homepage
      "hp1" : "ابحث عن منتج او متجر...",
      "hp2" : "اطلب من",
      "hp3" : "متاجر مختلفة",
      "hp4" : "أضف",
      "hp5" : "تصفح المتجر",
      "hp6" : "تمت إضافتها إلى السلة بنجاح!",
      "hp7": "المجموع",
      "hp8": "رسوم التوصيل",
      "hp9": "الإجمالي",
      "hp10": "الذهاب إلى الدفع",
      "hp11": "السلة",
      "hp12": "سلتك فارغة",
      "hp13": "الذهاب إلى القائمة",
      "hp14": "هل أنت متأكد أنك تريد مسح سلة التسوق؟",
      "hp15" : "قد تم حذفه من السلة",
      "hp16" : "المفضلة",
      "hp17" : "كل منتجاتك المفضلة في مكان واحد",
      "hp18" : "الصورة مفقودة",
      "hp19" : "الدفع",
      "hp20" : "",
      "hp21" : "",

      //bottom app bar
      "ba1" : "رئيسية",
      "ba2" : "مفضلة",
      "ba3" : "طلبات",
      "ba4" : "حسابك",
    }
  };

}