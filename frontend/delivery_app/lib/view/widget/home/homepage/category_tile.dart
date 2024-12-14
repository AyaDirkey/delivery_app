import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:frontend/core/constant/color.dart';

class CategoryTile extends StatelessWidget{
  final String name;
  final String image;
  final void Function() onTap;
  final bool isSelected;
  const CategoryTile({
    super.key, 
    required this.name, 
    required this.image, 
    required this.onTap, 
    required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: onTap,
              child: Container(
                height: 60,
                width: 60,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: isSelected ? AppColor.primaryColor
                  : AppColor.darkGray
                ),
                child: SvgPicture.network(
                  image,
                  // ignore: deprecated_member_use
                  color: isSelected ? AppColor.white
                  : AppColor.gray,
                )
              ),
            ),
            const SizedBox(height: 10,),
            Text(
              name,
              style: isSelected ? Theme.of(context).textTheme.bodySmall?.
              copyWith(color: AppColor.primaryColor)
              : Theme.of(context).textTheme.bodySmall,
            )
          ],
        ),
      );
  }

}