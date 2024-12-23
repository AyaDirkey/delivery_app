import 'package:flutter/material.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/location/custom_button.dart';
import 'package:frontend/view/widget/location/custom_searchlocation.dart';
import 'package:frontend/view/widget/location/custom_map.dart';
import 'package:get/get.dart';

class ShareLocation extends StatelessWidget {
  const ShareLocation({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ShareloactionControllerImp());
    return Scaffold(
      body: GetBuilder<ShareloactionControllerImp>(
        builder: (controller) => Stack(children: [
          //Map
          CustomeMap(
            controller: controller,
          ),
          //search widget
          Positioned(
            top: 40,
            left: 15,
            right: 15,
            child: CustomSearchlocation(
              controller: controller,
            ),
          ),
          //current location button
          Positioned(
              bottom: 100,
              right: 20,
              child: FloatingActionButton(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                onPressed: () {
                  controller.showCurrentLocation();
                },
                child: const Icon(Icons.location_searching_rounded),
              )),

          Positioned(
            bottom: 30,
            right: 20,
            left: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //skip button
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: CustomConfirmButton(
                      label: "map3".tr,
                      buttonColor: AppColor.gray,
                      onPressed: () {
                        controller.next();
                      },
                    ),
                  ),
                ),
                // confirm button
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: CustomConfirmButton(
                      label: "map2".tr,
                      buttonColor: AppColor.primaryColor,
                      onPressed: () {
                        controller.next();
                      },
                    ),
                  ),
                ),
              ],
            ),
          )
        ]),
      ),
    );
  }
}
