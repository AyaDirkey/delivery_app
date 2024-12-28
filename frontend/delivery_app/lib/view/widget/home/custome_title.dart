import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomeTitle extends StatelessWidget{
  final String title;
  const CustomeTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Text(title.tr,
              style: Theme.of(context).textTheme.titleMedium,
            ),
    );
  }

}