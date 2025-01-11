String getPriceString(double price) {
  if (price >= 1000000) {
    double newPrice = price / 1000000;
    String formatted = newPrice.toStringAsFixed(3);
    return '${formatted.replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), '')}M';
    
  }

  //to add commas after every 3 digits
  RegExp reg = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
  mathFunc(Match match) => '${match[1]},';

  return "$price"
      .replaceAll(RegExp(r"([.]*0+)(?!.*\d)"), '')
      .replaceAllMapped(reg, mathFunc);
}

// bool hasDecimal(double number) {
//   // Check if the number has a decimal part by comparing it to its integer part
//   return number != number.toInt();
// }
