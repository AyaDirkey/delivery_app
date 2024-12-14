import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomFloatingActionButton extends StatelessWidget{
  const CustomFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      backgroundColor: AppColor.primaryColor,
      onPressed: (){},
      child: const Icon(
        Icons.shopping_basket_outlined, 
        color: AppColor.white,
        size: 30,
      ),
    );
  }
}