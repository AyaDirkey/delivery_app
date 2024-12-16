import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomeProductTileFav extends StatelessWidget {
  const CustomeProductTileFav({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: () {},
        icon: const Icon(
          Icons.favorite_outline,
          color: AppColor.primaryColor,
          size: 30,
        ));
  }
}
