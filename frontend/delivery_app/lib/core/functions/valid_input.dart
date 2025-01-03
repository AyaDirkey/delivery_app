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
    if(convertNumber(val) == null){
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

// validateCardNumber(String cardNumber) {
//   // Remove spaces or dashes
//   cardNumber = cardNumber.replaceAll(RegExp(r'[\s\-]'), '');

//   // Check if card number is exactly 16 digits
//   if (cardNumber.length != 16 || !RegExp(r'^[0-9]+$').hasMatch(cardNumber)) {
//     return "Card number should be 16 numbers";
//   }

//   // Apply Luhn algorithm
//   int sum = 0;
//   bool alternate = false;

//   for (int i = cardNumber.length - 1; i >= 0; i--) {
//     int n = int.parse(cardNumber[i]);
//     if (alternate) {
//       n *= 2;
//       if (n > 9) n -= 9;
//     }
//     sum += n;
//     alternate = !alternate;
//   }

//   if(!(sum % 10 == 0)){
//     return "Invalid Card Number";
//   } // If sum is divisible by 10, the card number is valid
// }

// validateCardExpiryDate(String expiryDate) {
//   // Validate that the expiry date matches MM/YY format
//   RegExp regExp = RegExp(r"^(0[1-9]|1[0-2])\/([0-9]{2})$");
//   if (!regExp.hasMatch(expiryDate)) {
//     return "Invalid"; // Invalid format
//   }

//   // Extract month and year
//   final parts = expiryDate.split('/');
//   int month = int.parse(parts[0]);
//   int year = int.parse(parts[1]);

//   // Get the current date
//   final now = DateTime.now();
//   final currentYear = now.year % 100; // Only the last 2 digits of the year
//   final currentMonth = now.month;

//   // Check if the expiry date is in the future
//   if (year < currentYear || (year == currentYear && month < currentMonth)) {
//     return "Expired"; // Expiry date is in the past
//   }
// }

// validateCVV(String cvv) {
//   // CVV must be a 3 digit number
//   if(!RegExp(r'^[0-9]{3}$').hasMatch(cvv)){
//     return "3 digits only";
//   }
// }