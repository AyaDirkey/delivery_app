import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';

abstract class MapDriverController extends GetxController {}

class MapDriverControllerImp extends MapDriverController {
  Rx<LatLng> currentLocation = Rx<LatLng>(LatLng(0.0, 0.0));
  RxList<LatLng> markers = <LatLng>[].obs;
  late MapController mapController;
  RxDouble zoomLevel = 13.0.obs;

  @override
  void onInit() {
    super.onInit();
    _startLocationTracking();
  }

  // void _addTestMarkers() {
  //   markers.addAll([
  //     LatLng(37.7749, -122.4194), // San Francisco
  //     LatLng(34.0522, -118.2437), // Los Angeles
  //     LatLng(40.7128, -74.0060),  // New York
  //   ]);
  //   updateZoomLevel();
  // }

  void _startLocationTracking() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      // Handle permission denial
      return;
    }

    // Get the current position of the user
    Position position = await Geolocator.getCurrentPosition(
      // ignore: deprecated_member_use
      desiredAccuracy: LocationAccuracy.high,
    );

    currentLocation.value = LatLng(position.latitude, position.longitude);

    // Listen for location updates (if needed)
    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // Update location every 10 meters
      ),
    ).listen((Position position) {
      currentLocation.value = LatLng(position.latitude, position.longitude);
    });
  }

  void addMarker(LatLng position) {
    markers.add(position);
  }

  void updateZoomLevel() {
    if (markers.isEmpty) return;

    double minLat = markers.first.latitude;
    double maxLat = markers.first.latitude;
    double minLon = markers.first.longitude;
    double maxLon = markers.first.longitude;

    for (var marker in markers) {
      minLat = marker.latitude < minLat ? marker.latitude : minLat;
      maxLat = marker.latitude > maxLat ? marker.latitude : maxLat;
      minLon = marker.longitude < minLon ? marker.longitude : minLon;
      maxLon = marker.longitude > maxLon ? marker.longitude : maxLon;
    }

    double latDiff = maxLat - minLat;
    double lonDiff = maxLon - minLon;

    // Zoom level adjustment based on the bounds
    zoomLevel.value = (latDiff > lonDiff) ? 13.0 : 12.0;
  }
}
