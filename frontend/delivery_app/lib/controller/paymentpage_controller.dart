import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class PaymentPageController extends GetxController{
  validateCard();
  setCardNumber(String value);
  setExpiryDate(String value);
  setCardHolderName(String value);
  setCvvCode(String value);
}

class PaymentPageControllerImp extends PaymentPageController{
  GlobalKey<FormState> formsate = GlobalKey<FormState>();
  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName = '';
  String cvvCode = '';


  bool isCvvFocused = false;
  
  @override
  validateCard() {
    var formdata = formsate.currentState;
    if(formdata!.validate()){
    }
  }
  
  @override
  setCardHolderName(String value) {
    cardHolderName = value;
    update();
  }
  
  @override
  setCardNumber(String value) {
    cardNumber = value;
    update();
  }
  
  @override
  setCvvCode(String value) {
    cvvCode = value;
    update();
  }
  
  @override
  setExpiryDate(String value) {
    expiryDate = value;
    update();
  }

}