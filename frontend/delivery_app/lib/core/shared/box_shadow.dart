import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

BoxShadow appBoxShadow({double? offset}) {
  return BoxShadow(
    color: AppColor.black.withOpacity(0.3),
    offset: Offset(0, offset ?? 3),
    blurRadius: 5,
  );
}
