import 'dart:convert';
import 'package:delivery_admin_web/core/class/status_request.dart';
import 'package:delivery_admin_web/core/functions/check_internet.dart';
import 'package:dio/dio.dart';
import 'package:either_dart/either.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:developer' as developer;

class Crud {

  Future<Either<StatusRequest, Map>> postData(String linkurl, Map data, {String? token}) async {
    try {
    // Check for internet connectivity
    if (await checkInternet()) {
      // Setup headers
      Map<String, String> headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };

      // Add token if provided
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }

      // Make the HTTP POST request
      var response = await http.post(
        Uri.parse(linkurl), // Correct order: Uri, headers, body
        headers: headers,
        body: jsonEncode(data), // Encode body data as JSON
      );

      // Debug print status code and response body
      debugPrint("Status Code: ${response.statusCode}");
      debugPrint("Response Body: ${response.body}");

      // Check if the response status is successful (200 or 201)
      if (response.statusCode == 200 || response.statusCode == 201) {
        Map responseBody = jsonDecode(response.body); // Decode JSON response body
        return Right(responseBody); // Return success result
      } else {
        // Return server failure if the response code is not 200 or 201
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      // Return offline failure if no internet connection is detected
      return const Left(StatusRequest.offlinefaliure);
    }
  } catch (e) {
    // Log error and return server exception
    developer.log("Error: $e");
    return const Left(StatusRequest.serverException);
  }
  } 

   Future<Either<StatusRequest, Map>> postMultiData(String linkurl, FormData formData, {String? token}) async {
    try{
      final Dio dio = Dio();
      if(await checkInternet()){
        Map<String, String> headers = {
          'Accept': 'application/json',
          // 'Content-Type': 'application/json'
        };
        if (token != null && token.isNotEmpty) {
          headers['Authorization'] = 'Bearer $token';
        }
        var response = await dio.post(
          options: Options(headers: headers),
          linkurl,
          data: formData
        );
        debugPrint("+++++++++++++++++${response.statusCode}");
        debugPrint("+++++++++++++++++${response.data}");
        if(response.statusCode == 200 || response.statusCode == 201) {
          
          Map responsebody = response.data;
          return Right(responsebody);
        }
        else {
          return const Left(StatusRequest.serverfailure);
        }
      }
      else {
        return const Left(StatusRequest.offlinefaliure);
      }
    }catch(e){
      developer.log("Error $e");
      return const Left(StatusRequest.serverException);
    }
  } 
}