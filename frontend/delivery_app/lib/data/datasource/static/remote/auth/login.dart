import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postdataPhone(String phone, String password, String fcm) async{
    Map data = {
      "number" : phone,
      "password" : password,
      "fcm_token": fcm
    };
    
    
    var response = await crud.postData(AppLink.phoneLogin, data);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  postdataEmail(String email, String password, String fcm) async{
    var response = await crud.postData(AppLink.emailLogin, {
      "email" : email,
      "password" : password,
      "fcm_token": fcm
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}
