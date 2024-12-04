import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postdata(String phone, String password) async{
    var response = await crud.postData(AppLink.login, {
      "number" : phone,
      "password" : password,
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}