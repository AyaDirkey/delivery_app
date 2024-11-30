import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/controller/shareloaction_controller.dart';
import 'package:latlong2/latlong.dart';

class CustomeMap extends StatelessWidget{
  final ShareloactionControllerImp controller;
  const CustomeMap({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return  FlutterMap(
          mapController: controller.mapController,
          options: MapOptions(
            initialCenter: const LatLng(33.5132, 36.2768),
            initialZoom: 13.0,
            onTap: (tapPosition, latlng){
              controller.setCurrLocation(latlng);
            }
          ),
          children: [
          TileLayer(
            urlTemplate: "https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png",
          ),
          //MarkerLayer(markers: controller.markerList),
          if(controller.currectLocation != null)
          MarkerLayer(
              markers: [
                Marker(
                  point: controller.currectLocation!, 
                  child: const Icon(Icons.location_on, 
                    color: Colors.indigo,
                    size: 40,
              ))
            ],),
        ]);
    }
  }