import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/middleware/appmiddleware.dart';
import 'package:frontend/view/screen/auth/login.dart';
import 'package:frontend/view/screen/auth/success_signup.dart';
import 'package:frontend/view/screen/auth/verifycode_signup.dart';
import 'package:frontend/view/screen/home/driver/delivering_order_details_page.dart';
import 'package:frontend/view/screen/home/driver/pending_order_details_page.dart';
import 'package:frontend/view/screen/home/notification_page.dart';
import 'package:frontend/view/screen/home/shared/account/edit_account_page.dart';
import 'package:frontend/view/screen/home/user/cartpage.dart';
import 'package:frontend/view/screen/home/user/checkoutpage.dart';
import 'package:frontend/view/screen/home/user/homepage/shop_details_page.dart';
import 'package:frontend/view/screen/home/homscreen.dart';
import 'package:frontend/view/screen/home/shared/account/languagepage.dart';
import 'package:frontend/view/screen/home/user/orders/edit_order_page.dart';
import 'package:frontend/view/screen/home/user/orders/order_details_page.dart';
import 'package:frontend/view/screen/home/user/paymentpage.dart';
import 'package:frontend/view/screen/location.dart';
import 'package:frontend/view/screen/auth/forgetpassword/forgetpassword.dart';
import 'package:frontend/view/screen/auth/forgetpassword/resetpassword.dart';
import 'package:frontend/view/screen/auth/signup.dart';
import 'package:frontend/view/screen/auth/forgetpassword/success_resetpassword.dart';
import 'package:frontend/view/screen/auth/forgetpassword/verifycode_resetpassword.dart';
import 'package:frontend/view/screen/onboarding.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

  List<GetPage<dynamic>>? routes = [
  GetPage(name: "/", page: () => const OnBoarding(), 
    middlewares: [AppMiddleware()]
  ),
  GetPage(name: AppRoute.location, page: () => const ShareLocation()),
  GetPage(name: AppRoute.login, page: () => const Login()),

  //signup
  GetPage(name: AppRoute.signUp, page: () => const SignUp()),
  GetPage(name: AppRoute.verfiyCodeSignUp, page: () => const VerfiyCodeSignUp()),
  GetPage(name: AppRoute.successSignup, page: () => const SuccessSignup()),

  //forget password
  GetPage(name: AppRoute.forgetPassword, page: () => const ForgetPassword()),
  GetPage(name: AppRoute.verfiyCodeResetPassord, page: () => const VerfiyCodeResetPassword()),
  GetPage(name: AppRoute.resetPassword, page: () => const ResetPassword()),
  GetPage(name: AppRoute.successResetpassword, page: () => const SuccessResetPassword()),


  //home page
  GetPage(name: AppRoute.homePage, page: () => const Homscreen()),
  GetPage(name: AppRoute.notificationPage, page: () => const NotificationPage()),

  GetPage(name: AppRoute.shopDetailsPage, page: () => const ShopDetailsPage()),
  GetPage(name: AppRoute.languagePage, page: () => const LanguagePage()),
  
  GetPage(name: AppRoute.cartPage, page: () => const Cartpage()),
  GetPage(name: AppRoute.checkout, page: () => const CheckoutPage()),
  GetPage(name: AppRoute.paymentPage, page: () => const PaymentPage()),
  GetPage(name: AppRoute.orderDetails, page: () => const OrderDetailsPage()),
  GetPage(name: AppRoute.editOrder, page: () => const EditOrderPage()),
  GetPage(name: AppRoute.pendingOrderDetails, page: () => const PendingOrderDetailsPage()),
  GetPage(name: AppRoute.deliveringOrderDetails, page: () => const DeliveringOrderDetailsPage()),

  GetPage(name: AppRoute.editAcountPage, page: () => const EditAccountPage()),


  
];

