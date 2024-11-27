import 'package:flutter_map/flutter_map.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/data/model/marker_data_model.dart';
import 'package:frontend/data/model/onboardingmodel.dart';

List<OnBoardingModel> onBoardingList = [
  OnBoardingModel(
    title: "All your favourite ", 
    body: "Order from the best local shops with easy, on-demand delivery.",
    image: AppImageAsset.onboarding1,
  ),
  OnBoardingModel(
    title: "Get your order on time ", 
    body: "Experience hassle-free delivery with precision timing. Track your orders in real-time and trust us to get your items to your doorstep exactly when you need them!",
    image: AppImageAsset.onboarding2,
  ),
  OnBoardingModel(
    title: "Where exactly are you? ", 
    body: "By knowing your current location, we can accurately estimate delivery times and ensure that your orders arrive when you need them.",
    image: AppImageAsset.onboarding3,
  ),
];

List<MarkerDataModel> markersDataList = [

];
List <Marker> markerList = [

];

List<dynamic> searchResultsList = [

];
