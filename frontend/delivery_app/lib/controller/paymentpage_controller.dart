import 'package:credit_card_validator/credit_card_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/core/functions/warning_dialog.dart';
import 'package:get/get.dart';

abstract class PaymentPageController extends GetxController {
  validateCard();
  bool validateCreditCardInfo(String ccNum, String expDate, String cvv);
  String getCardIcon();
  changeBrandName(CardType? brand);
}

class PaymentPageControllerImp extends PaymentPageController {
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
      warningDialog("${"Invalid".tr} ${"hp40".tr}.");
      return false;
    }

    if (!expDateResults.isPotentiallyValid) {
      warningDialog("${"Invalid".tr} ${"hp41".tr}.");
      return false;
    }

    if (!cvvResults.isPotentiallyValid) {
      warningDialog("${"Invalid".tr} ${"hp42".tr}.");
      return false;
    }
    return true;
  }

  @override
  validateCard() {
    bool valid = validateCreditCardInfo(
        cardNumber.value, expiryDate.value, cvvCode.value);
    if (valid) {
      if(cardHolderName.value == ''){
        warningDialog("${"Invalid".tr} ${"hp44".tr}.");
      }
      else{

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
}
