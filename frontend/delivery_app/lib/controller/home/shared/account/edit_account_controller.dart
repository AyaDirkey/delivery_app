import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/constant/routes.dart';
import 'package:frontend/core/functions/handlingdata_controller.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/data/datasource/static/remote/home/user.dart';
import 'package:frontend/data/model/location_model.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:developer' as developer;

abstract class EditAccountController extends GetxController {
  initialData();
  goToLocationPage();
  updateProfile();
  pickImage();
  deleteProfilePicture();
}

class EditAccountControllerImp extends EditAccountController {
  AppServices appServices = Get.find();

  StatusRequest statusRequest = StatusRequest.none;

  UserData userData = UserData(Get.find());

  GlobalKey<FormState> formsate = GlobalKey<FormState>();
  String? profilePicture;
  String? firstName;
  String? lastName;
  LocationModel? locationModel;

  File? imagefile;
  final ImagePicker _picker = ImagePicker();

  TextEditingController? firstNameController;
  TextEditingController? lastNameController;

  @override
  void onInit() {
    initialData();
    super.onInit();
  }

  @override
  initialData() {
    profilePicture = Get.arguments["profilePicture"];
    firstName = Get.arguments["firstName"];
    lastName = Get.arguments["lastName"];
    locationModel = Get.arguments["locationModel"];
    firstNameController = TextEditingController(text: firstName);
    lastNameController = TextEditingController(text: lastName);
  }

  @override
  goToLocationPage() async {
    var result = await Get.toNamed(AppRoute.location, arguments: {
      'latitude': locationModel?.latitude,
      'longitude': locationModel?.longitude
    });
    if (result != null) {
      locationModel = LocationModel();
      locationModel!.city = result["city"];
      locationModel!.street = result['street'];
      locationModel!.latitude = result['latitude'];
      locationModel!.longitude = result['longitude'];
      update();
    }
  }

  @override
  updateProfile() async {
    var formdata = formsate.currentState;
    if (formdata!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await userData.updateProfile(
          firstNameController!.text,
          lastNameController!.text,
          locationModel?.toJson(),
          imagefile,
          "${await appServices.getToken()}");
      developer.log("=============================== Controller $response ");
      statusRequest = handlingData(response);
      if (statusRequest == StatusRequest.success) {
        if (response["status"] == 200) {
          appServices.sharedPreference
              .setString("first_name", response["data"]["first_name"]);
          appServices.sharedPreference
              .setString("last_name", response["data"]["last_name"]);
          if (response["data"]["location"] != null) {
            appServices.sharedPreference.setString(
                "location", jsonEncode(response["data"]["location"]));
          }
          if (response["data"]["images"].isNotEmpty) {
            appServices.sharedPreference
                .setString("image", response["data"]["images"][0]["path"]);
          }
          Get.back(result: true);
        }
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
  }

  @override
  Future<void> pickImage() async {
    // Pick an image from the gallery
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

      if (image != null) {
        imagefile = File(image.path);
      }
    } catch (_) {}

    update();
  }

  @override
  void dispose() {
    firstNameController?.dispose();
    lastNameController?.dispose();
    super.dispose();
  }

  @override
  deleteProfilePicture() {
    imagefile = null;
    profilePicture = null;
    update();
  }
}
