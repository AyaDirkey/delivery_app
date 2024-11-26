import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class ShareLocation extends StatelessWidget {
  const ShareLocation({super.key});

  @override
  Widget build(BuildContext context) {
    ShareloactionControllerImp controller = Get.put(ShareloactionControllerImp()) ; 
    return  Scaffold(
      body: 
        Stack(
          children: [
            FlutterMap(
              mapController: controller.mapController,
              options: MapOptions(
                //initialCenter: LatLng(33.5132, 36.2768),
                //initialCenter: controller.userLocation,
                initialZoom: 13.0,
                onTap: (tapPosition, latlng){
        
                }
              ),
              children: [
                TileLayer(
                  urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                )
            ]),
            Container(
              width: 80,
              height: 80,
              color: Colors.grey,
              child: MaterialButton(
                onPressed: (){
                  controller.showCurrentLocation();
                },
                child: const Icon(Icons.location_on),
              ),
            ),
            Positioned(
              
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
              ),)
          ]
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