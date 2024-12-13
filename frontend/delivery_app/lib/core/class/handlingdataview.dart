import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:lottie/lottie.dart';

class HandlingDataView extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const HandlingDataView({super.key, 
    required this.statusRequest, 
    required this.widget
  });

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
      ? Center (
        child: Lottie.asset(AppImageAsset.loading),
      )
      : statusRequest == StatusRequest.offlinefaliure
      ? Center (
        child: Lottie.asset(AppImageAsset.offlinefaliure),
      )
      : statusRequest == StatusRequest.serverfailure || statusRequest == StatusRequest.serverException
      ? Center (
        child: Lottie.asset(AppImageAsset.serverfailure),
      )
      : statusRequest == StatusRequest.failure 
      ? Center (
        child: Lottie.asset(AppImageAsset.serverfailure),
      ): widget;
  }
}

class HandlingDataRequest extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const HandlingDataRequest({super.key, 
    required this.statusRequest, 
    required this.widget
  });

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
      ? Center (
        child: Lottie.asset(AppImageAsset.loading),
      )
      : statusRequest == StatusRequest.offlinefaliure
      ? Center (
        child: Lottie.asset(AppImageAsset.offlinefaliure),
      )
      : statusRequest == StatusRequest.serverfailure
      ? Center (
        child: Lottie.asset(AppImageAsset.serverfailure),
      )
      : widget;
  }
}