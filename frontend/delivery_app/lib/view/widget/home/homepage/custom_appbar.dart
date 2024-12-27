import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomHomePageAppbBar extends StatelessWidget{
  final String searchHintText;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onSearchIconPressed;
  final void Function()? onPressedNotification;
  final void Function(String)? onChanged;
  final TextEditingController searchcontroller;
  const CustomHomePageAppbBar({
    super.key, 
    required this.searchHintText, 
    required this.onPressedNotification,
    required this.onFieldSubmitted,
    required this.onChanged,
    required this.searchcontroller, this.onSearchIconPressed
  });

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
              boxShadow: [
                BoxShadow(
                  color: AppColor.black.withOpacity(0.4), 
                  offset: const Offset(0, 3), 
                  blurRadius: 4,
                  spreadRadius: 1, 
                ),
              ],
              ),
              child: TextFormField(
                onChanged: onChanged,
                controller: searchcontroller,
                cursorColor: AppColor.primaryColor,
                style: Theme.of(context).textTheme.labelMedium,
                decoration: InputDecoration(
                  prefixIcon: IconButton(
                    onPressed: onSearchIconPressed,
                    icon: const Icon(Icons.search,
                      color: AppColor.primaryColor,),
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
            )
          ),
          IconButton(
            onPressed: onPressedNotification, 
            icon: const Icon(
              Icons.notifications_active_outlined, 
              color: AppColor.primaryColor,
              size: 30,
            ))
        ],
      ),);
  }

}