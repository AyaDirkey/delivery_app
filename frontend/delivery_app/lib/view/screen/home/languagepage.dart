import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/localization/changelocal.dart';
import 'package:get/get.dart';

class LanguagePage extends GetView<LocaleController> {
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: AppColor.background,
        appBar: AppBar(title: Text("Languages")),
        body: ListView(children: [
          ListTile(
            title: const Text("English"),
            leading: Checkbox(
              value: controller.getLang() ==
                  "en", // Only one can be selected at a time
              onChanged: (bool? value) {
                controller.changeLang("en");
              },
            ),
          ),
          ListTile(
            title: const Text("العربية"),
            leading: Checkbox(
              value: controller.getLang() ==
                  "ar", // Only one can be selected at a time
              onChanged: (bool? value) {
                controller.changeLang("ar");
              },
            ),
          )
        ]));
  }
}
