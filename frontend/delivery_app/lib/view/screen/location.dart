import 'package:flutter/material.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/location/custom_searchlocation.dart';
import 'package:frontend/view/widget/location/custome_map.dart';
import 'package:get/get.dart';

class ShareLocation extends StatelessWidget {
  const ShareLocation({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ShareloactionControllerImp()) ; 
    return  Scaffold(
      body: 
        GetBuilder<ShareloactionControllerImp>(builder: (controller) =>
           Stack(
            children: [
              //Map
              CustomeMap(controller: controller,),
              //search widget
              Positioned(
                top: 40,
                left: 15,
                right: 15,
                child: CustomSearchlocation(controller: controller,),
              ),
              //current location button
              Positioned(
                bottom: 120,
                right: 20,
                child: FloatingActionButton(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  onPressed: (){
                    controller.showCurrentLocation();
                  },
                  child: const Icon(Icons.location_searching_rounded),
                )
              ),

              Positioned(
                bottom: 20,
                right: 20,
                left: 20,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.center,
                      colors: [
                        AppColor.redColor,
                        AppColor.primaryColor,
                    ]) 
                  ),
                  child: MaterialButton(
                    textColor: Colors.white,
                    color: AppColor.primaryColor,
                    onPressed: (){
                      controller.next();
                    },
                    child: const Text(
                      "Confirm", 
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                            ),),
                              ),
                ),)
          
              /*/Container(
                width: 80,
                height: 80,
                color: Colors.grey,
                child: MaterialButton(
                  onPressed: (){
                    controller.showCurrentLocation();
                  },
                  child: const Icon(Icons.location_on),
                ),
              ),*/
              /*Positioned(
                bottom: 50,
                right: 20,
                left: 20,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.center,
                      colors: [
                        AppColor.redColor,
                        AppColor.primaryColor,
                    ]) 
                  ),
                  child: MaterialButton(
                    textColor: Colors.white,
                    color: AppColor.primaryColor,
                    onPressed: (){
                      controller.next();
                    },
                    child: const Text(
                      "Confirm", 
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                            ),),
                              ),
                ),)*/
            ]
          ),
        ),
        
      
      
      
      
      /*Container(
                child: Column(
          children: [
            const Text("location"),
            MaterialButton(
              onPressed: (){
                controller.next();
              },
              child: const Text("Sign in"),
            )
          ],
        )
      )*/
    );
  }
}