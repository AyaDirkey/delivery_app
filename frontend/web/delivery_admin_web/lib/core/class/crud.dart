// import 'dart:convert';
// import 'package:delivery_admin_web/core/class/status_request.dart';
// import 'package:dio/dio.dart';
// import 'package:either_dart/either.dart';
// import 'package:flutter/material.dart';
// import 'package:frontend/core/class/statusrequest.dart';
// import 'package:frontend/core/functions/checkinternet.dart';
// import 'package:http/http.dart' as http;
// import 'dart:developer' as developer;

// class Crud {

//   Future<Either<StatusRequest, Map>> postData(String linkurl, Map data, {String? token}) async {
//     try{
//       if(await checkInternet()){
//         Map<String, String> headers = {
//           'Accept': 'application/json',
//           'Content-Type': 'application/json'
//         };
//         if (token != null && token.isNotEmpty) {
//           headers['Authorization'] = 'Bearer $token';
//         }
//         var response = await http.post(
//           headers: headers,
//           Uri.parse(linkurl),
//           body: jsonEncode(data)
//         );
//         debugPrint("+++++++++++++++++${response.statusCode}");
//         debugPrint("+++++++++++++++++${jsonDecode(response.body)}");
//         if(response.statusCode == 200 || response.statusCode == 201) {
          
//           Map responsebody = jsonDecode(response.body);
//           return Right(responsebody);
//         }
//         else {
//           return const Left(StatusRequest.serverfailure);
//         }
//       }
//       else {
//         return const Left(StatusRequest.offlinefaliure);
//       }
//     }catch(e){
//       developer.log("Error $e");
//       return const Left(StatusRequest.serverException);
//     }
//   } 

//    Future<Either<StatusRequest, Map>> postMultiData(String linkurl, FormData formData, {String? token}) async {
//     try{
//       final Dio dio = Dio();
//       if(await checkInternet()){
//         Map<String, String> headers = {
//           'Accept': 'application/json',
//           // 'Content-Type': 'application/json'
//         };
//         if (token != null && token.isNotEmpty) {
//           headers['Authorization'] = 'Bearer $token';
//         }
//         var response = await dio.post(
//           options: Options(headers: headers),
//           linkurl,
//           data: formData
//         );
//         debugPrint("+++++++++++++++++${response.statusCode}");
//         debugPrint("+++++++++++++++++${response.data}");
//         if(response.statusCode == 200 || response.statusCode == 201) {
          
//           Map responsebody = response.data;
//           return Right(responsebody);
//         }
//         else {
//           return const Left(StatusRequest.serverfailure);
//         }
//       }
//       else {
//         return const Left(StatusRequest.offlinefaliure);
//       }
//     }catch(e){
//       developer.log("Error $e");
//       return const Left(StatusRequest.serverException);
//     }
//   } 
// }