import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class AppRefreshIndicator extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  const AppRefreshIndicator(
      {super.key, required this.onRefresh, required this.child});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColor.primaryColor,
      backgroundColor: AppColor.tileColor,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
