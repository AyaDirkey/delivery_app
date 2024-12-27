import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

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
          //           AppColor.white, 
          //         ])
          //         ),
          child: image == ""
            ? Center(child: Text(
              "hp18".tr,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontStyle: FontStyle.italic
              )
            ))
            : Image.network(
            image,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
