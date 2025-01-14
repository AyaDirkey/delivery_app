import 'package:get/get.dart';

validInput(val, min, max, type){

  if(val.isEmpty) {
    return "$type field can't be left Empty";
  }

  if(type == "name") {
    val = val.replaceAll(" ","");
    if(val == ""){
      return "$type field can't be left Empty";
    }
    
  }

  if(type == "email") {
    if(!GetUtils.isEmail(val)){
      return "not valid email";
    }
  }

  if(type == "phone number") {
    if(!GetUtils.isPhoneNumber(val)){
      return "not valid phone";
    }
    if(convertNumber(val) == null && val != "0000000000"){
      return "not a syrian number";
    }
  }

  if(val.length < min) {
    return "$type can't be less than $min";
  }

   if(val.length > max) {
    return "$type can't be less than $max";
  }

  
}

convertNumber(val){
  val = val.replaceAll(" ","");
  RegExp syrianPhoneRegex = RegExp(r'^(?:\+963|0)(\d{9})$');
  var match = syrianPhoneRegex.firstMatch(val);
  return match?.group(1);
}