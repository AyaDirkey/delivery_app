String getPriceString(double price) {
  if (price >= 1000000) {
    double newPrice = price / 1000000;
    String formatted = newPrice.toStringAsFixed(3);
    return '${formatted.replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), '')}M';
    // if (hasDecimal(newPrice)) {
    //   return "${newPrice.toStringAsFixed(3)}M";
    // } 
    // return "${newPrice.toInt()}M";
    
  }

  // if(price >= 1000){
  //   return "${price/1000}K";
  // }
  return "$price".replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), '');
  // if (hasDecimal(price)) {
  //   return "$price";
  // } else {
  //   return "${price.toInt()}";
  // }
}

// bool hasDecimal(double number) {
//   // Check if the number has a decimal part by comparing it to its integer part
//   return number != number.toInt();
// }
