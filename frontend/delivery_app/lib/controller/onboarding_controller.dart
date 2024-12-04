import 'package:frontend/core/constant/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:frontend/core/services/services.dart';
import 'package:get/get.dart';
import 'package:frontend/data/datasource/static/static.dart';

abstract class OnBoardingController extends GetxController {
  next();
  onPageChanged(int index);
}

class OnBoardingControllerImp extends OnBoardingController {
  late PageController pageController;

  var currentPage = 0.obs;

  AppServices appServices = Get.find();
 
  @override
  next() {
    currentPage++;

    if (currentPage > onBoardingList.length - 1) {
      appServices.sharedPreference.setBool("onboarding", true);
      Get.offAllNamed(AppRoute.location);
    } else {
      pageController.animateToPage(currentPage.value,
          duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
    }
  }

  @override
  onPageChanged(int index) {
    currentPage.value = index;
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
