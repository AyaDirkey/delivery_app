import 'package:get/get.dart';

validInput(val, min, max, type){

  if(type == "email") {
    if(!GetUtils.isEmail(val)){
      return "not valid email";
    }
  }

  if(type == "phone") {
    if(!GetUtils.isPhoneNumber(val)){
      return "not valid phone";
    }
    RegExp syrianPhoneRegex = RegExp(r'^(?:\+963|0)(\d{9})$');
    var match = syrianPhoneRegex.firstMatch(val);
    if(match == null){
      return "not a syrian number";
    }
    else {
      print(match.group(1));
    }
  }

 if(val.isEmpty) {
    return "value can't be Empty";
  }

  if(val.length < min) {
    return "can't be less than $min";
  }

   if(val.length > max) {
    return "can't be less than $max";
  }
}