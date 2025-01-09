import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomeQuantityVerticalContainer extends StatelessWidget {
  final int index;
  final void Function()? addOnPressed;
  final void Function()? removeOnPressed;
  final void Function(String)? onFieldSubmitted;
  final TextEditingController textEditingController;

  final dynamic addonPressed;

  const CustomeQuantityVerticalContainer(
      {super.key,
      required this.index,
      this.addonPressed,
      this.removeOnPressed,
      this.addOnPressed,
      required this.textEditingController,
      this.onFieldSubmitted});

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomQuantityIcon(icon: Icons.add, onPressed: addOnPressed),
          Center(
            child: TextFormField(
                cursorHeight: 30,
                textAlignVertical: TextAlignVertical.center,
                cursorColor: AppColor.primaryColor,
                controller: textEditingController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                ),
                onFieldSubmitted: onFieldSubmitted),
          ),
          CustomQuantityIcon(icon: Icons.remove, onPressed: removeOnPressed
              // controller.removeQuantity(index);
              )
        ],
      );
    });
  }
}

class CustomQuantityIcon extends StatelessWidget {
  final IconData icon;
  final void Function()? onPressed;
  const CustomQuantityIcon(
      {super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      color: AppColor.gray,
    );
  }
}
