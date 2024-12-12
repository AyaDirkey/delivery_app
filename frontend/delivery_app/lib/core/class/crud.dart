import 'dart:convert';

import 'package:either_dart/either.dart';
import 'package:frontend/core/class/statusrequest.dart';
import 'package:frontend/core/functions/checkinternet.dart';
import 'package:http/http.dart' as http;

class Crud {

  Future<Either<StatusRequest, Map>> postData(String linkurl, Map data) async {
    try{
      if(await checkInternet()){
        var response = await http.post(
          headers: {
          'Accept': 'application/json',
          },
          Uri.parse(linkurl),
          body: data
        );
        print("+++++++++++++++++${response.statusCode}");
        if(response.statusCode == 200 || response.statusCode == 201) {
          
          Map responsebody = jsonDecode(response.body);
          return Right(responsebody);
        }
        else {
          return const Left(StatusRequest.serverfailure);
        }
      }
      else {
        return const Left(StatusRequest.offlinefaliure);
      }
    }catch(_){
      return const Left(StatusRequest.serverException);
    }
  } 

  Future<Either<StatusRequest, Map>> getData(String linkurl) async {
    try{
      if(await checkInternet()){
        var response = await http.get(
          headers: {
          'Accept': 'application/json',
          },
          Uri.parse(linkurl),
        );
        print("+++++++++++++++++${response.statusCode}");
        if(response.statusCode == 200 || response.statusCode == 201) {
          
          Map responsebody = jsonDecode(response.body);
          return Right(responsebody);
        }
        else {
          return const Left(StatusRequest.serverfailure);
        }
      }
      else {
        return const Left(StatusRequest.offlinefaliure);
      }
    }catch(_){
      return const Left(StatusRequest.serverException);
    }
  } 
}