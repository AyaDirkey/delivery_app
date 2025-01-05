import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

BoxShadow appBoxShadow() {
  return BoxShadow(
    color: AppColor.black.withOpacity(0.3),
    offset: const Offset(0, 3),
    blurRadius: 5,
  );
}
