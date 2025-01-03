import 'dart:io';

import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class CustomProfilePicture extends StatelessWidget {
  final String? image;
  final File? imagefile;
  final String name;
  final double radius;
  const CustomProfilePicture(
      {super.key,
      required this.image,
      required this.name,
      required this.radius,
      this.imagefile});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if(imagefile != null || image != null){
          Get.to(FullScreenImageView(image: image, imagefile: imagefile ));
        }
      },
      child: Container(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: AppColor.background,
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withOpacity(0.4),
                offset: const Offset(0, 3),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ]),
        child: CircleAvatar(
          radius: radius,
          backgroundColor: AppColor.background,
          backgroundImage: imagefile != null
              ? FileImage(
                  imagefile!,
                )
              : image != null && "${AppLink.images}/$image".isNotEmpty
                  ? NetworkImage("${AppLink.images}/$image")
                  : null,
          child: image == null && imagefile == null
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
                        ? const EdgeInsets.only(top: 20)
                        : null,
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
      ),
    );
  }
}


class FullScreenImageView extends StatelessWidget {
  final String? image;
  final File? imagefile;

  const FullScreenImageView({super.key, this.image, this.imagefile});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: PhotoViewGallery.builder(
          itemCount: 1,
          builder: (context, index) {
            return PhotoViewGalleryPageOptions(
              imageProvider: imagefile != null
                  ? FileImage(imagefile!)
                  : image != null
                      ? NetworkImage("${AppLink.images}/$image")
                      : null,
              minScale: PhotoViewComputedScale.contained,
              maxScale: PhotoViewComputedScale.covered,
            );
          },
          scrollPhysics: const BouncingScrollPhysics(),
          backgroundDecoration: const BoxDecoration(
            color: Colors.black,
          ),
          pageController: PageController(),
        ),
      ),
    );
  }
}