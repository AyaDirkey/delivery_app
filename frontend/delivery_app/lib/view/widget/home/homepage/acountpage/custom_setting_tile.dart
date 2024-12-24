import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:frontend/core/constant/color.dart';

class CustomSettingTile extends StatelessWidget {
  final String title;
  final IconData leading;
  final Widget trailing;
  final double iconSize;
  const CustomSettingTile(
      {super.key,
      required this.title,
      required this.leading,
      required this.trailing,
      required this.iconSize});

  @override
  Widget build(BuildContext context) {
    return ListTile(
        title: Text(title,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.bold)),
        leading: Icon(
          leading,
          color: AppColor.primaryColor,
          size: iconSize,
        ),
        trailing: trailing);
  }
}
