import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

abstract class ShareloactionController extends GetxController {
  next();
}

class ShareloactionControllerImp extends ShareloactionController {

  late MapController mapController;
  late TextEditingController searchController;


  Position? position;

  /*bool isDragging = false;
  bool isSearching = false;*/

  LatLng? selectedPosition;
  LatLng? userLocation;
  //LatLng? draggedPosition;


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
      userLocation = currentLatln;
      update();
    } 
    catch(e){
      print(e);
    }
  }

  
  /*void moveToLocation(double lat, double lan){
    LatLng location = LatLng(lat, lan);
    mapController.move(location, 15.0);
    selectedPosition = location;
    searchResultsList = [];
    isSearching = false;
    searchController.clear();
    update();
  }*/
  
  @override
  next() {
    Get.offAllNamed(AppRoute.login);
    
  }

  @override
  void onInit() {
    mapController = MapController();
    searchController = TextEditingController();
    super.onInit();
  }
}