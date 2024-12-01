import 'package:flutter/material.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CustomConfirmButton extends GetView<ShareloactionControllerImp>{
  final String label;
  final Color buttonColor;
  const CustomConfirmButton({
    super.key, 
    required this.label, 
    required this.buttonColor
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
      onPressed: (){
        controller.next();
      },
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