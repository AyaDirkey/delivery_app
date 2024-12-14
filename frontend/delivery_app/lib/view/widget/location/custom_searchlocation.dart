import 'package:flutter/material.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:get/get.dart';

class CustomSearchlocation extends StatelessWidget{
  final ShareloactionControllerImp controller;
  const CustomSearchlocation({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
          children: [
            SizedBox(
              height: 55,
              child: TextField(
                controller: controller.searchController,
                decoration: InputDecoration(
                  hintText: "map1".tr,
                  hintStyle: const TextStyle(
                    fontSize: 15
                  ),
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: controller.isSearching.value? IconButton(
                    onPressed: (){
                      controller.searchController.clear();
                      controller.isSearching.value = false;
                      controller.searchResultsList = [];
                    }, 
                  icon: const Icon(Icons.clear)):null
                ),
                onTap: (){
                  controller.isSearching.value = true;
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
        );
  }

}