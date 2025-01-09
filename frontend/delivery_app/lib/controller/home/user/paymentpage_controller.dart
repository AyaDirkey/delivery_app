import 'dart:convert';

import 'package:credit_card_validator/credit_card_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:frontend/controller/home/user/floating_action_button_controller.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/functions/get_dialog.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/order.dart';
import 'package:frontend/data/model/location_model.dart';
import 'package:get/get.dart';
import 'dart:developer' as developer;

abstract class PaymentPageController extends GetxController {
  validateCard();
  bool validateCreditCardInfo(String ccNum, String expDate, String cvv);
  String getCardIcon();
  changeBrandName(CardType? brand);
  storeOrder();
}

class PaymentPageControllerImp extends PaymentPageController {
  OrderData orderData = OrderData(Get.find());
  AppServices appServices = Get.find();
  StatusRequest statusRequest = StatusRequest.none;
  FloatingActionButtonControllerImp floatingActionButtonController = Get.find();

  List productsList = [];
  LocationModel? locationModel;
  int? orderId;

  GlobalKey<FormState> formsate = GlobalKey<FormState>();
  RxString cardNumber = ''.obs;
  RxString expiryDate = ''.obs;
  RxString cardHolderName = ''.obs;
  RxString cvvCode = ''.obs;
  var cardBrand = CardType.otherBrand.obs;

  TextEditingController cardNumberController = TextEditingController();

  bool isCvvFocused = false;

  final CreditCardValidator _ccValidator = CreditCardValidator();

  @override
  void onInit() {
    productsList = Get.arguments["productsList"];
    locationModel = Get.arguments["locationModel"];
    orderId = Get.arguments["orderId"];
    super.onInit();
  }

  @override
  bool validateCreditCardInfo(String ccNum, String expDate, String cvv) {
    ccNum = ccNum.replaceAll(' ', '');

    var ccNumResults = _ccValidator.validateCCNum(
      ccNum,
    );
    var expDateResults = _ccValidator.validateExpDate(expDate);
    var cvvResults = _ccValidator.validateCVV(cvv, ccNumResults.ccType);

    if (!ccNumResults.isPotentiallyValid ||
        ccNum.length != 16 ||
        !RegExp(r'^[0-9]+$').hasMatch(ccNum)) {
      warningDialog("${"check14".tr} ${"check8".tr}.");
      return false;
    }

    if (!expDateResults.isPotentiallyValid) {
      warningDialog("${"check14".tr} ${"check9".tr}.");
      return false;
    }

    if (!cvvResults.isPotentiallyValid) {
      warningDialog("${"check14".tr} ${"check10".tr}.");
      return false;
    }
    return true;
  }

  @override
  validateCard() {
    bool valid = validateCreditCardInfo(
        cardNumber.value, expiryDate.value, cvvCode.value);
    if (valid) {
      if (cardHolderName.value == '') {
        warningDialog("${"check14".tr} ${"check12".tr}.");
      } else {
        storeOrder();
      }
    }
  }

  String formatCardNumber(String input) {
    // Remove all non-digit characters
    String sanitizedInput = input.replaceAll(" ", '');
    // Add space after every 4 digits
    StringBuffer formattedInput = StringBuffer();
    for (int i = 0; i < sanitizedInput.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formattedInput.write(' ');
      }
      formattedInput.write(sanitizedInput[i]);
    }
    return formattedInput.toString();
  }

  @override
  String getCardIcon() {
    if (cardBrand.value == CardType.visa) {
      return AppImageAsset.visa;
    } else if (cardBrand.value == CardType.rupay) {
      return AppImageAsset.rupay;
    } else if (cardBrand.value == CardType.discover) {
      return AppImageAsset.discover;
    } else if (cardBrand.value == CardType.americanExpress) {
      return AppImageAsset.americanExpress;
    } else if (cardBrand.value == CardType.mastercard) {
      return AppImageAsset.mastercard;
    } else if (cardBrand.value == CardType.unionpay) {
      return AppImageAsset.unionpay;
    } else {
      return AppImageAsset.creditCard;
    }
  }

  @override
  changeBrandName(CardType? brand) {
    if (brand != null) {
      cardBrand.value = brand;
    }
  }

  @override
  storeOrder() async {
    statusRequest = StatusRequest.loading;
    update();
    List orderProducts = [];
    for (var product in productsList) {
      orderProducts
          .add({"id": product.id, "quantity": product.demandedQuantity});
    }
    var response = await orderData.storeOrder(orderId, orderProducts,
        locationModel!.toJson(), "credit", "${await appServices.getToken()}");
    developer.log("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response["status"] == 200) {
        // List responseData = response["data"];
        await appServices.sharedPreference
            .setString('cart', jsonEncode({"data": []}));
        floatingActionButtonController.setProductsCount(0);
        Get.offAllNamed(AppRoute.homePage);
      } else if (response["status"] == 0) {
        confirmDialog("check18", () async {
          await appServices.sharedPreference
              .setString('cart', jsonEncode({"data": []}));
          floatingActionButtonController.setProductsCount(0);
          Get.offAllNamed(AppRoute.cartPage);
        });
      }
    }
    update();
  }
}
