import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:latlong2/latlong.dart';

class CustomeMap extends StatelessWidget{
  final ShareloactionControllerImp controller;
  const CustomeMap({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return  FlutterMap(
          mapController: controller.mapController,
          options: MapOptions(
            initialCenter: controller.currentLocation ?? const LatLng(33.5132, 36.2768),
            initialZoom: 15.0,
            onTap: (tapPosition, latlng){
              controller.setCurrLocation(latlng);
            }
          ),
          children: [
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
          ),
          //MarkerLayer(markers: controller.markerList),
          if(controller.currentLocation != null)
          MarkerLayer(
              markers: [
                Marker(
                  rotate: true,
                  point: controller.currentLocation!, 
                  child: const Icon(Icons.location_on,
                    color: AppColor.primaryColor,
                    size: 40,
                  )
                )
            ],),
        ]);
    }
  }