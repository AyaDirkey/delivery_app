import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postdataPhone(String phone, String password) async{
    var response = await crud.postData(AppLink.login, {
      "number" : phone,
      "password" : password,
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  postdataEmail(String email, String password) async{
    var response = await crud.postData(AppLink.login, {
      "email" : email,
      "password" : password,
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}
