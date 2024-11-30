import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class ShareLocation extends StatelessWidget {
  const ShareLocation({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ShareloactionControllerImp()) ; 
    return  Scaffold(
      body: 
        Container(
          child: GetBuilder<ShareloactionControllerImp>(builder: (controller) =>
             Stack(
              children: [
                FlutterMap(
                  mapController: controller.mapController,
                  options: MapOptions(
                    //initialCenter: LatLng(33.5132, 36.2768),
                    //initialCenter: controller.userLocation,
                    initialZoom: 13.0,
                    onTap: (tapPosition, latlng){
                      controller.selectedPosition = latlng;
                      controller.draggedPosition = controller.selectedPosition;
                    }
                  ),
                  children: [
                  TileLayer(
                    urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
                  ),
                  MarkerLayer(markers: controller.markerList),
            
                  if(controller.isDragging.value && controller.draggedPosition != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: controller.draggedPosition!, 
                          child: const Icon(Icons.location_on, 
                            color: Colors.indigo,
                            size: 40,
                      ))
                    ],),
                  
                  if(controller.userLocation != null)
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: controller.userLocation!, 
                          child: const Icon(Icons.location_on, 
                            color: Colors.green,
                            size: 40,
                      ))
                    ],)
            
                ]),
            
                //search widget
                Positioned(
                  top: 40,
                  left: 15,
                  right: 15,
                  child: Column(
                    children: [
                      SizedBox(
                        height: 55,
                        child: TextField(
                          controller: controller.searchController,
                          decoration: InputDecoration(
                            hintText: "Search Place...",
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(50),
                              borderSide: BorderSide.none,
                            ),
                            prefixIcon: const Icon(Icons.search),
                            /*suffixIcon: controller.isSearching.value? IconButton(onPressed: (){
                              controller.searchController.clear();
                            }, icon: Icon(Icons.clear))*/
                          ),
                          onTap: (){
                            controller.isSearching.value = true;
                            print(controller.isSearching.value);
                          },
                        ),
                      ),
                      if(controller.isSearching.value && controller.searchResultsList.isNotEmpty)
                      Container(
                        color: Colors.white,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: controller.searchResultsList.length,
                          itemBuilder: (ctx, index){
                            final place = controller.searchResultsList[index];
                            return ListTile(
                              title: Text(place['display_name'],),
                              onTap: (){
                                final lat = double.parse(place['lat']);
                                final lon = double.parse(place['lon']);
                                controller.moveToLocation(lat, lon);
                              },
                            );
                          }),
                      )
                    ],
                  )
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