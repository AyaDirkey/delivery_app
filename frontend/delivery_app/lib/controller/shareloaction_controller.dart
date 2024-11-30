import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/data/model/marker_data_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;


abstract class ShareloactionController extends GetxController {
  get mapController => null;

  next();
}

class ShareloactionControllerImp extends ShareloactionController {
  
  var markersDataList = <MarkerDataModel>[].obs;
  var markerList = <Marker>[].obs;
  List<dynamic> searchResultsList = [].obs;

  @override
  late MapController mapController;
  late TextEditingController searchController;

  RxBool isSearching = false.obs;

  LatLng? selectedPosition;
  LatLng? currectLocation;

  void setCurrLocation(LatLng latlng){
    currectLocation = latlng;
    update();
  }
  Future <Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if(!serviceEnabled){
      return Future.error("Location serives are disables");
    }

    permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.denied){
      Geolocator.requestPermission();
      if(permission == LocationPermission.denied){
        return Future.error("Location permission are denied");
      }
    }
    if(permission == LocationPermission.deniedForever){
      return Future.error("Location permission are permanently denied");
    }
    return await Geolocator.getCurrentPosition();
  }

  void showCurrentLocation() async {
    try{
      Position position = await determinePosition();
      LatLng currentLatln = LatLng(position.latitude, position.longitude);
      mapController.move(currentLatln, 15.0);
      currectLocation = currentLatln;
      update();
    } 
    catch(e){
      print(e);
    }
  }

  void addMarker(LatLng position, String title, String description){
    final markerData = MarkerDataModel(position: position, title: title, description: description);
    markersDataList.add(markerData);
    markerList.add(Marker(
      point: position, 
      width: 80,
      height: 80,
      child: GestureDetector(
        //onTap: () => showMarkerInfo(markerData),
        onTap: (){},
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColor.gray,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                title,
                style: const TextStyle(
                  color: AppColor.black,
                  fontWeight: FontWeight.bold
                ),
              ),
            ),
            const Icon(Icons.location_on,
            color: AppColor.redColor,
            size: 40,)
          ],
        ),
      ),
      )
    );
  }


  Future<void> searchPlaces (String query) async {
    if(query.isEmpty){
      searchResultsList = [];
      update();
      return;
    }

    final url = 
        'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);
    
    if(data.isNotEmpty){
      searchResultsList = data;
    }
    else{
      searchResultsList = [];
    }
    update();
  }

  //move to specific locations

  void moveToLocation(double lat, double lan){
  LatLng location = LatLng(lat, lan);
  currectLocation = location;
  mapController.move(location, 15.0);
  selectedPosition = location;
  searchResultsList = [];
  isSearching.value = false;
  searchController.clear();
  update();
  }

  @override
  next() {
    Get.offAllNamed(AppRoute.login);
    
  }

  @override
  void onInit() {
    mapController = MapController();
    searchController = TextEditingController();
    searchController.addListener((){
      searchPlaces(searchController.text);
    });
    super.onInit();
  }
}