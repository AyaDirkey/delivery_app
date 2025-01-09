import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:get/get.dart';

class CustomAccountAppbar extends StatelessWidget
    implements PreferredSizeWidget {
  final Widget customProfilePicture;
  const CustomAccountAppbar({super.key, required this.customProfilePicture});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      centerTitle: true,
      toolbarHeight: 170,
      backgroundColor: AppColor.background,
      iconTheme: const IconThemeData(
        color: AppColor.white,
      ),
      flexibleSpace: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          //appbar
          Container(
            height: Get.width / 2,
            width: Get.width,
            color: AppColor.background,
            child: Image.asset(
              AppImageAsset.accountTopbar2,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: Get.width / 5,
            child: Container(
              padding: const EdgeInsets.all(10),
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: AppColor.background,
              ),
              child: customProfilePicture,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(160.0);
}
