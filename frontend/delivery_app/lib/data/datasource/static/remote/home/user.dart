import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class UserData {
  Crud crud;
  UserData(this.crud);

  getFavorites(String token) async {
    var response = await crud.postData(AppLink.favorites, {}, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  addFavorite(int productid, String token) async {
    var response = await crud.postData(
        AppLink.addFavorite,
        {
          "id": "$productid",
        },
        token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  removeFavorite(int productid, String token) async {
    var response = await crud.postData(
        AppLink.removeFavorite,
        {
          "id": "$productid",
        },
        token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  search(String word, String token, {String? url}) async {
    String link = "";
    if(url != null){
      link += url;
    }
    else{
      link = AppLink.search;
    }
    var response = await crud.postData(
        link,
        {
          "word": word,
        },
        token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  updateProfile(String firstName, String lastName, Map? location,
      File? image, String token) async {
    Map<String, dynamic> formDataMap = {
      "first_name": firstName,
      "last_name": lastName,
    };
    if (location != null) {
      formDataMap["location"] = jsonEncode(location);
    }
    if (image != null) {
      formDataMap['image[]'] = 
        await MultipartFile.fromFile(image.path);
      
    }
    var response = await crud.postMultiData(
        AppLink.update, FormData.fromMap(formDataMap),
        token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}
