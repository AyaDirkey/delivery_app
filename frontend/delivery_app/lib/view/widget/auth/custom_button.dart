import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  final bool isDisabled;
  const CustomButton(
      {super.key,
      required this.text,
      required this.onPressed, required this.isDisabled,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.center,
              colors: [
                isDisabled ?AppColor.darkGray: AppColor.redColor ,
                isDisabled ?AppColor.darkGray:AppColor.primaryColor,
              ])),
      child: MaterialButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(vertical: 10),
        onPressed: isDisabled ? null : onPressed,
        child: Text(text,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: isDisabled ? AppColor.lightGray: AppColor.white)),
      ),
    );
  }
}
