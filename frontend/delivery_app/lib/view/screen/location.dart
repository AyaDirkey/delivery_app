import 'package:flutter/material.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:frontend/core/shared/custom_button.dart';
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
              bottom: 150,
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
                // Expanded(
                //   flex: 2,
                //   child: Padding(
                //     padding: const EdgeInsets.symmetric(horizontal: 8),
                //     child: CustomButton(
                //       text: "map3".tr,
                //       onPressed: () {
                //         controller.confirmLocation();
                //       },
                //       isDisabled: false,
                //     ),
                //   ),
                // ),
                //confirm button
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          width: double.infinity,
                          child: CustomButton(
                            text: "confirm".tr,
                            onPressed: () {
                              controller.confirmLocation();

                            }, 
                            isDisabled: controller.currentLocation == null,
                          ),
                        ),
                        InkWell(
                          onTap: (){
                            Get.back(result: null);
                          },
                          child: Text(
                            "map2".tr
                          )
                        )
                      ],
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
