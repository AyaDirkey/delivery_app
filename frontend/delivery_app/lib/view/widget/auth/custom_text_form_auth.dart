import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';

class CustomTextFormAuth extends StatelessWidget {
  final String hinttext;
  final String labeltext;
  final IconData iconData; 
  final TextEditingController? mycontroller;
  final String? Function(String?)? valid;

  const CustomTextFormAuth( 
      {super.key,
      required this.hinttext,
      required this.labeltext,
      required this.iconData,
      required this.mycontroller,
      required this.valid,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 40),
      child: TextFormField(
        validator: valid,
        controller: mycontroller,
        style: const TextStyle(
          color: AppColor.gray
        ),
        cursorColor: AppColor.primaryColor,
        decoration: InputDecoration(
          hintText: hinttext,
          hintStyle: const TextStyle(fontSize: 14,),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 5, horizontal: 30),

          label: Container(
              margin: const EdgeInsets.symmetric(horizontal: 9),
              child: Text(
                labeltext, 
                style: const TextStyle(color: AppColor.gray),
              )),
          suffixIcon: Icon(iconData),
          suffixIconColor: AppColor.gray,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: const BorderSide(color: AppColor.primaryColor),
          ),
          enabledBorder:
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(30),
                borderSide: const BorderSide(color: AppColor.gray)
              )),
          
      ),
    );
  }
}