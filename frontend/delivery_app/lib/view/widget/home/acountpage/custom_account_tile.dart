import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomAccountTile extends StatelessWidget {
  final String title;
  final IconData leading;
  final Widget? trailing;
  final Color? color;
  const CustomAccountTile(
      {super.key,
      required this.title,
      required this.leading,
      required this.trailing, this.color,});

  @override
  Widget build(BuildContext context) {
    return ListTile(
        title: Text(title,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color
                )),
        leading: Icon(
          leading,
          color: color ?? AppColor.gray,
          size: 25,
        ),
        trailing: trailing);
  }
}
