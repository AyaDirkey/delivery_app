import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/imageasset.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      backgroundColor: AppColor.background,
      iconTheme: const IconThemeData(
        color: AppColor.white,
      ),
      elevation: 0.0,
      title: Text('App Name',
          style: Theme.of(context)
              .textTheme
              .headlineLarge!
              .copyWith(color: AppColor.white,
            )
          ),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(image: AssetImage(AppImageAsset.topbar),
          fit: BoxFit.cover,
        )
        ),
      ),
  );
}
  
  @override
  Size get preferredSize => const Size.fromHeight(160.0);

}