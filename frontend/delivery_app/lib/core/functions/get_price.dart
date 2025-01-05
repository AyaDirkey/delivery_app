String getPriceString(double price) {
  if (price >= 1000000) {
    double newPrice = price / 1000000;
    if (hasDecimal(newPrice)) {
      return "${newPrice}M";
    } else {
      return "${newPrice.toInt()} M";
    }
  }

  // if(price >= 1000){
  //   return "${price/1000}K";
  // }
  if (hasDecimal(price)) {
    return "$price";
  } else {
    return "${price.toInt()} ";
  }
}

bool hasDecimal(double number) {
  // Check if the number has a decimal part by comparing it to its integer part
  return number != number.toInt();
}
