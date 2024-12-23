import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class VerfiyCodeSignUpData {
  Crud crud;
  VerfiyCodeSignUpData(this.crud);
  postdata(String otp, String token) async{
    var response = await crud.postData(AppLink.verifyCode, {
      "otp" : otp,
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}