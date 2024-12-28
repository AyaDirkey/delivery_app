import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
          backgroundColor: AppColor.background,
          foregroundColor: AppColor.primaryColor,
          centerTitle: true,
          title: Text("Credit Card"),
          titleTextStyle: Theme.of(context).textTheme.titleLarge),
      body: Text("credit card")
    );
  }
}