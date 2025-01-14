import 'package:delivery_admin_web/core/constant/color.dart';
import 'package:flutter/material.dart';

BoxShadow appBoxShadow({double? offset}) {
  return BoxShadow(
    color: AppColor.black.withOpacity(0.3),
    offset: Offset(0, offset ?? 3),
    blurRadius: 5,
  );
}
