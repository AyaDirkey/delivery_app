import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/shared/acountpage/custom_profilepic.dart';

class CustomDriverAppbar extends StatelessWidget {
  final String name;
  final String? profilePicture;
  final void Function()? onPressedNotification;
  const CustomDriverAppbar({super.key, required this.name, required this.profilePicture, this.onPressedNotification});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CustomProfilePicture(
              image: profilePicture,
              name: name,
              radius: 20,
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                name,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            )
          ],
        ),
        IconButton(
            onPressed: onPressedNotification,
            icon: const Icon(
              Icons.notifications_active_outlined,
              color: AppColor.primaryColor,
              size: 30,
            ))
      ],
    );
  }
}
