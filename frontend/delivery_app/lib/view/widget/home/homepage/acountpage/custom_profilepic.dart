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
      child: CircleAvatar(
        radius: radius,
        backgroundColor: AppColor.whitePrimaryColor,
        backgroundImage: image != "" && "${AppLink.images}/$image".isNotEmpty
            ? NetworkImage("${AppLink.images}/$image")
            : null,
        child: image == ""
            ? Text(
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
              )
            : null,
      ),
    );
  }
}
