import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:frontend/core/constant/color.dart';

class CustomeProductTileImage extends StatelessWidget {
  final String image;
  const CustomeProductTileImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        child: Container(
           color: AppColor.white,
          // decoration: const BoxDecoration(
          //     gradient: LinearGradient(
          //         begin: Alignment.topCenter,
          //         end: Alignment.bottomCenter,
          //         colors: [
          //           AppColor.lightGray, 
          //           Colors.transparent
          //         ])),
          child: Image.network(
            image,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
