import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomConfirmButton extends StatelessWidget{
  final String label;
  final Color buttonColor;
  final void Function() onPressed;
  const CustomConfirmButton({
    super.key, 
    required this.label, 
    required this.buttonColor,
    required this.onPressed, 
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor, 
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
        )
      ),
      onPressed: onPressed,
      child: Text(
        label, 
        style: const TextStyle(
          color: AppColor.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
      ),),
    );
  }

}