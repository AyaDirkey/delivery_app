import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/controller/home/driver/map_driver_controller.dart';
import 'package:get/get.dart';

class MapDriverPage extends StatelessWidget {
  const MapDriverPage({super.key});

  @override
  Widget build(BuildContext context) {
    final MapDriverControllerImp mapController =
        Get.put(MapDriverControllerImp());
    return Scaffold(
      body: Obx(() {
        return FlutterMap(
            options: MapOptions(
              initialCenter: mapController.currentLocation.value,
              initialZoom: mapController.zoomLevel.value,
              onTap: (tapPosition, point) {
                mapController.addMarker(point);
                mapController.updateZoomLevel();
              },
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c'],
              ),
              MarkerLayer(
                markers: [
                  // Marker for current location
                  Marker(
                    point: mapController.currentLocation.value,
                    child: const Icon(Icons.location_on, color: Colors.blue),
                  ),
                  // Markers for all added locations
                  ...mapController.markers.map((markerPosition) => Marker(
                        point: markerPosition,
                        child: const Icon(Icons.location_on, color: Colors.red),
                      )),
                ],
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [
                      mapController.currentLocation.value,
                      ...mapController.markers
                    ],
                    strokeWidth: 4.0,
                    color: Colors.blue,
                  ),
                ],
              ),
            ]);
      }),
    );
  }
}
