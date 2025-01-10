import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/box_shadow.dart';

class CustomOrderDriverButton extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  final Color color;
  final double width;
  const CustomOrderDriverButton(
      {super.key,
      required this.text,
      this.onPressed,
      required this.color,
      required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 40,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color,
          boxShadow: [appBoxShadow()]
      ),
      child: MaterialButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(vertical: 10),
        onPressed: onPressed,
        child: Text(text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColor.white,
                fontWeight: FontWeight.bold,
                fontSize: 14)),
      ),
    );
  }
}
