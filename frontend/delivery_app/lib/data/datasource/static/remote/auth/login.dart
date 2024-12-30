import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postdataPhone(String phone, String password, String fcmToken) async{
    var response = await crud.postData(AppLink.phoneLogin, {
      "number" : phone,
      "password" : password,
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  postdataEmail(String email, String password, String fcmToken) async{
    var response = await crud.postData(AppLink.emailLogin, {
      "email" : email,
      "password" : password,
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}
