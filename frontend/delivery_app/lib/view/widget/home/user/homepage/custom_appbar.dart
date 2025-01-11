import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/box_shadow.dart';

class CustomHomePageAppbBar extends StatelessWidget {
  final String searchHintText;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onSearchIconPressed;
  final void Function()? onPressedNotification;
  final void Function(String)? onChanged;
  final TextEditingController searchcontroller;
  final int notificationCount;
  const CustomHomePageAppbBar(
      {super.key,
      required this.searchHintText,
      required this.onPressedNotification,
      required this.onFieldSubmitted,
      required this.onChanged,
      required this.searchcontroller,
      this.onSearchIconPressed,
      required this.notificationCount});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 20, right: 5, left: 5),
      child: Row(
        children: [
          Expanded(
              child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [appBoxShadow()],
            ),
            child: TextFormField(
              onChanged: onChanged,
              controller: searchcontroller,
              cursorColor: AppColor.primaryColor,
              style: Theme.of(context).textTheme.labelMedium,
              decoration: InputDecoration(
                prefixIcon: IconButton(
                  onPressed: onSearchIconPressed,
                  icon: const Icon(
                    Icons.search,
                    color: AppColor.primaryColor,
                  ),
                ),
                hintText: searchHintText,
                hintStyle: Theme.of(context).textTheme.labelMedium,
                border: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(30),
                ),
                filled: true,
                fillColor: AppColor.white,
              ),
              onFieldSubmitted: onFieldSubmitted,
            ),
          )),
          InkWell(
            onTap: onPressedNotification,
            child: Stack(
              children: [
                const SizedBox(
                  width: 40,
                  child: Icon(
                    Icons.notifications_active_outlined,
                    color: AppColor.primaryColor,
                    size: 30,
                  ),
                ),
                Visibility(
                  visible: notificationCount > 0,
                  child: Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.circular(100),
                            boxShadow: [appBoxShadow(offset: 1)]),
                        child: Center(
                          child: Text(
                            "$notificationCount",
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      )),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
