import 'package:flutter/material.dart';
import 'package:frontend/core/constant/imageasset.dart';
import 'package:frontend/data/model/bottom_appbar_model.dart';
import 'package:frontend/data/model/onboardingmodel.dart';
import 'package:frontend/view/screen/accountpage.dart';
import 'package:frontend/view/screen/favoritepage.dart';
import 'package:frontend/view/screen/homepage.dart';
import 'package:frontend/view/screen/ordersPage.dart';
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
    title: "Home",
    icon: Icons.home,
    widget: const HomePage(),
  ),
  BottomAppBarModel(
    title: "Fav",
    icon: Icons.favorite,
    widget: const FavoritePage(),
  ),
  BottomAppBarModel(
    title: "Order",
    icon: Icons.list_alt,
    widget: const OrdersPage(),
  ),
  BottomAppBarModel(
    title: "Account",
    icon: Icons.account_circle,
    widget: const AccountPage(),
  ),
];




