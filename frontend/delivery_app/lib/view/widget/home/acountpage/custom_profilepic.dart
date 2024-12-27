import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/linkapi.dart';

class CustomProfilePicture extends StatelessWidget {
  final String image;
  final String name;
  final double radius;
  const CustomProfilePicture(
      {super.key,
      required this.image,
      required this.name,
      required this.radius});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
                color: AppColor.black.withOpacity(0.4),
                offset: const Offset(0, 3),
                blurRadius: 4,
                spreadRadius: 1,
              ),
        ]
      ),
      child: CircleAvatar(
        radius: radius,
        backgroundColor: AppColor.background,
        backgroundImage: image != "" && "${AppLink.images}/$image".isNotEmpty
            ? NetworkImage("${AppLink.images}/$image")
            : null,
        child: image == ""
            ? Container(
              width: double.infinity,
              height: double.infinity,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColor.whitePrimaryColor,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Container(
                margin: Directionality.of(context) == TextDirection.rtl 
                  ? const EdgeInsets.only(top: 20) : null,
                child: Text(
                    name[0].toUpperCase(),
                    style: const TextStyle(
                        fontSize: 60.0,
                        color: AppColor.primaryColor,
                        fontWeight: FontWeight.bold,
                        shadows: [
                          Shadow(
                              blurRadius: 3.0,
                              color: AppColor.black,
                              offset: Offset(2.0, 2.0))
                        ]),
                  ),
              ),
            )
            : null,
      ),
    );
  }
}
