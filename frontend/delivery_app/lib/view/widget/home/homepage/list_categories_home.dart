import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:frontend/controller/homepage/homepage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class ListCategoriesHome extends GetView<HomePageControllerImp>{
  const ListCategoriesHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      height: 100,
      child: ListView.separated(
        separatorBuilder: (context, index) => const SizedBox(width: 20,),
        scrollDirection: Axis.horizontal,
        itemCount: controller.categoriesList.length,
        itemBuilder: (context, index) {
          return SizedBox(
            height: 100,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: (){
                    print("${controller.categoriesList[index]["name"]}");
                  },
                  child: Container(
                    height: 60,
                    width: 60,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      // border: Border.all(width: 1, color: AppColor.primaryColor),
                      borderRadius: BorderRadius.circular(30),
                      color: AppColor.darkGray
                    ),
                    child: SvgPicture.network(
                      "${AppLink.imageCategories}/${controller.categoriesList[index]["image"]}",
                      // ignore: deprecated_member_use
                      color: AppColor.gray,
                    )
                  ),
                ),
                const SizedBox(height: 10,),
                Text(
                  "${controller.categoriesList[index]["name"]}",
                  style: Theme.of(context).textTheme.bodySmall,
                )
              ],
            ),
          );
        }
      ),
    );
  }
}