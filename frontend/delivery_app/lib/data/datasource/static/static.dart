import 'package:flutter/material.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/data/model/bottom_appbar_model.dart';
import 'package:frontend/data/model/onboardingmodel.dart';
import 'package:frontend/view/screen/home/accountpage.dart';
import 'package:frontend/view/screen/home/favoritepage.dart';
import 'package:frontend/view/screen/home/homepage/homepage.dart';
import 'package:frontend/view/screen/home/orderspage.dart';
import 'package:get/get.dart';

List<OnBoardingModel> onBoardingList = [
  OnBoardingModel(
    title: "onboaridng1".tr, 
    body: "onboaridng2".tr,
    image: AppImageAsset.onboarding1,
  ),
  OnBoardingModel(
    title: "onboaridng3".tr, 
    body: "onboaridng4".tr,
    image: AppImageAsset.onboarding2,
  ),
  OnBoardingModel(
    title: "onboaridng5".tr, 
    body: "onboaridng6".tr,
    image: AppImageAsset.onboarding3,
  ),
];

List<BottomAppBarModel> bottomAppBarList = [
  BottomAppBarModel(
    title: "ba1".tr,
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    widget: const HomePage(),
  ),
  BottomAppBarModel(
    title: "ba2".tr,
    icon: Icons.favorite_outline,
    selectedIcon: Icons.favorite,
    widget: const FavoritePage(),
  ),
  BottomAppBarModel(
    title: "ba3".tr,
    icon: Icons.list_alt_outlined,
    selectedIcon: Icons.list_alt,
    widget: const OrdersPage(),
  ),
  BottomAppBarModel(
    title: "ba4".tr,
    icon: Icons.account_circle_outlined,
    selectedIcon: Icons.account_circle,
    widget: const AccountPage(),
  ),
];




