import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/custom_button.dart';
import 'package:get/get.dart';

class CustomeSuccesspage extends StatelessWidget{
  final String textone;
  final String texttwo;
  final void Function()? onPressed;
  const CustomeSuccesspage({
    super.key, 
    required this.onPressed,
    required this.textone,
    required this.texttwo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        color: AppColor.background,
        padding: const EdgeInsets.all(15),
        child: Column(children: [
          const Center(
              child: Icon(
            Icons.check_circle_outline,
            size: 200,
            color: AppColor.primaryColor,
          )),
          Text(textone,
          textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .headlineLarge!
                  .copyWith(fontSize: 30)),
          Text(texttwo),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              isDisabled: false,
                text: "successpage2".tr,
                onPressed: onPressed
            ),
          ),
          const SizedBox(height: 30)
        ]),
      );
  }

}