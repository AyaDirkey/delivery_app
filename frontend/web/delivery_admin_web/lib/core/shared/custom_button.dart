import 'package:delivery_admin_web/core/constant/color.dart';
import 'package:delivery_admin_web/core/shared/box_shadow.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  final bool isDisabled;
  final double? padding;
  const CustomButton(
      {super.key,
      required this.text,
      required this.onPressed, required this.isDisabled, this.padding,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          appBoxShadow()
        ],
          borderRadius: padding != null ? BorderRadius.circular(20 - padding!) : BorderRadius.circular(20),
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.center,
              colors: [
                isDisabled ?AppColor.lightGray: AppColor.redColor ,
                isDisabled ?AppColor.lightGray2:AppColor.primaryColor,
              ])),
      child: MaterialButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        padding: const EdgeInsets.symmetric(vertical: 10),
        onPressed: isDisabled ? null : onPressed,
        child: Text(text,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: isDisabled ? AppColor.gray: AppColor.white)),
      ),
    );
  }
}
