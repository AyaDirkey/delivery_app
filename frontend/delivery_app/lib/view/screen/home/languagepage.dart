import 'package:flutter/material.dart';
import 'package:frontend/core/localization/changelocal.dart';
import 'package:get/get.dart';

class LanguagePage extends GetView<LocaleController>{
  const LanguagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Languages")
      ),
      body: Text("Languages"),
    );
  }

}