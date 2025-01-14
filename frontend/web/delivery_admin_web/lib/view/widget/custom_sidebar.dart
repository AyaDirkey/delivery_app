import 'package:delivery_admin_web/controller/homescreen_controller.dart';
import 'package:delivery_admin_web/core/constant/color.dart';
import 'package:delivery_admin_web/core/shared/box_shadow.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomSidebar extends StatelessWidget implements PreferredSizeWidget {
  const CustomSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;
    return GetBuilder<HomeScreenControllerImp>(builder: (controller) {
      return PreferredSize(
          preferredSize: Size(screenSize.width, 1000),
          child: Container(
            decoration: BoxDecoration(
                color: AppColor.tileColor, boxShadow: [appBoxShadow()]),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ...List.generate(controller.appbarList.length, (index) {
                          return Row(
                            children: [
                              Obx(
                                () => InkWell(
                                  onHover: (value) {
                                    controller.isHovering[index] = value;
                                  },
                                  onTap: () {
                                    controller.changePage(index);
                                  },
                                  child: Text(
                                    controller.appbarList[index].title!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            color:
                                                controller.isHovering[index] ==
                                                        true
                                                    ? AppColor.primaryColor
                                                    : null),
                                  ),
                                ),
                              ),
                              SizedBox(width: screenSize.width / 20),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      'Sign Up',
                      style: TextStyle(color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
          ));
    });
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
