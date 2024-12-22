import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class CustomeCartPriceContainer extends StatelessWidget{
  final String title;
  final String price;
  final bool isBold;
  const CustomeCartPriceContainer({super.key, required this.title, required this.price, required this.isBold});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isBold ? FontWeight.bold : null
            ),
          ),
          Text(
            price,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: isBold ? FontWeight.bold : null),
          ),
      ],),
    );
  }
}