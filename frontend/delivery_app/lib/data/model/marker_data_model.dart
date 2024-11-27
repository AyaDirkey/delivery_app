import 'package:latlong2/latlong.dart';

class MarkerDataModel {
  final LatLng position;
  final String title;
  final String description;

  MarkerDataModel({required this.position, required this.title, required this.description});

}