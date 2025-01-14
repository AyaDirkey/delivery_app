import 'package:delivery_admin_web/core/constant/color.dart';
import 'package:flutter/material.dart';

class CustomTextFormAuth extends StatelessWidget {
  final String hinttext;
  final String labeltext;
  final IconData iconData; 
  final TextEditingController? mycontroller;
  final String? Function(String?)? valid;
  final String type;
  final bool? obscureText;
  final void Function()? onTapIcon;

  const CustomTextFormAuth( 
      {super.key, 
      required this.hinttext, 
      required this.labeltext, 
      required this.iconData, 
      required this.mycontroller, 
      required this.valid, 
      required this.type, 
      this.obscureText,
      this.onTapIcon,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 30),
      child: TextFormField(
        validator: valid,
        controller: mycontroller,
        keyboardType: type == "phone" ? TextInputType.phone :
          type == "email" ?  TextInputType.emailAddress :
          TextInputType.text,
        obscureText: obscureText == null || !obscureText!? false : true,
          style: const TextStyle(
            color: AppColor.gray
          ),
        cursorColor: AppColor.primaryColor,
        decoration: InputDecoration(
          hintText: hinttext,
          hintStyle: const TextStyle(fontSize: 14, color: AppColor.lightGray),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 5, horizontal: 30),
          label: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                labeltext, 
                style: const TextStyle(color: AppColor.gray),
              )),
          suffixIcon: InkWell(
            onTap: onTapIcon,
            child: obscureText == null? Icon(iconData) : 
              !obscureText! ?const Icon(Icons.visibility) : 
              const Icon(Icons.visibility_off),
          ),
          suffixIconColor: AppColor.gray,
          border:
            OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: AppColor.primaryColor),
          ),
          enabledBorder:
              OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: AppColor.gray)
              )),
          
      ),
    );
  }
}