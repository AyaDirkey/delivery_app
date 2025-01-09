import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/core/services/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;
import 'dart:developer' as developer;

abstract class ShareloactionController extends GetxController {
  confirmLocation();
}

class ShareloactionControllerImp extends ShareloactionController {
  AppServices appServices = Get.find();

  //var markersDataList = <MarkerDataModel>[].obs;
  var markerList = <Marker>[].obs;
  List<dynamic> searchResultsList = [].obs;

  late MapController mapController;
  late TextEditingController searchController;

  RxBool isSearching = false.obs;

  LatLng? selectedPosition;
  LatLng? currentLocation;
  String city = '';
  String street = '';

  void setCurrLocation(LatLng latlng) {
    currentLocation = latlng;

    update();
  }

  reverseGeocode(double latitude, double longitude) async {
    final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?lat=$latitude&lon=$longitude&format=json');

    try {
      final response = await http.get(url, headers: {
        'User-Agent':
            'YourAppName/1.0 (your.email@example.com)', // Required by Nominatim
        'Accept-Language':
            "${appServices.sharedPreference.getString("language")}",
      });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data != null && data['address'] != null) {
         var address = data['display_name'];
         List addressList = address.split(',');
         city = addressList[addressList.length - 2];
         street = addressList[addressList.length - 3];
         for(int i = addressList.length - 4; i >=0 ; i--){
          street = "$street, ${addressList[i]}";
         }
        }
      } else {
        developer.log('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      developer.log('Error: $e');
    }
  }

  Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error("Location serives are disabled");
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error("Location permission are denied");
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return Future.error("Location permission are permanently denied");
    }
    return await Geolocator.getCurrentPosition();
  }

  void showCurrentLocation() async {
    try {
      Position position = await determinePosition();
      LatLng currentLatln = LatLng(position.latitude, position.longitude);
      mapController.move(currentLatln, 15.0);
      currentLocation = currentLatln;
      update();
    } catch (e) {
      developer.log("$e");
    }
  }

  Future<void> searchPlaces(String query) async {
    if (query.isEmpty) {
      searchResultsList = [];
      update();
      return;
    }

    final url =
        'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    if (data.isNotEmpty) {
      searchResultsList = data;
    } else {
      searchResultsList = [];
    }
    update();
  }

  //move to specific locations

  void moveToLocation(double lat, double lan) {
    LatLng location = LatLng(lat, lan);
    currentLocation = location;
    mapController.move(location, 15.0);
    selectedPosition = location;
    searchResultsList = [];
    isSearching.value = false;
    searchController.clear();
    update();
  }

  // @override
  // next() {
  //   Get.offAllNamed(AppRoute.login);
  // }

  @override
  void onInit() {
    mapController = MapController();
    searchController = TextEditingController();
    searchController.addListener(() {
      searchPlaces(searchController.text);
    });
    if(Get.arguments['latitude'] != null && Get.arguments['longitude'] != null){
      currentLocation = LatLng(Get.arguments['latitude'], Get.arguments['longitude']);
    }
    super.onInit();
  }

  @override
  confirmLocation() async {
    if (currentLocation != null) {
      await reverseGeocode(
          currentLocation!.latitude, currentLocation!.longitude);
      developer.log(
          "*****City $city *** $street");

      Get.back(result: {
        'city': city,
        'street': street,
        'latitude': currentLocation!.latitude,
        'longitude': currentLocation!.longitude
      });
    }
  }
}
