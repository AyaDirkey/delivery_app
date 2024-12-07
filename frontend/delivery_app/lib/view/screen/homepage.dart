import 'package:flutter/material.dart';
import 'package:frontend/controller/home_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class HomePage extends StatelessWidget {
  const HomePage ({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomePageControllerImp());
    return  Scaffold(
      
      backgroundColor: AppColor.background,
      body: Container(
        child: ListView(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 20),
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.search,
                          color: AppColor.primaryColor,),
                          hintText: "hp1".tr,
                          hintStyle: const TextStyle(
                            color: AppColor.lightGray,
                          ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        filled: true,
                        fillColor: AppColor.darkGray,
                      ),
                    )
                  ),
                  IconButton(
                    onPressed: (){}, 
                    icon: const Icon(
                      Icons.notifications_active_outlined, 
                      color: AppColor.primaryColor,
                      size: 30,
                    ))
                ],
              ),),
              Container()
          ],
        ),
      ),
    );
  }
}