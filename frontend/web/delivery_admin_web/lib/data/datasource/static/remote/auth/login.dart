import 'package:delivery_admin_web/core/class/crud.dart';
import 'package:delivery_admin_web/linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postdataPhone(String phone, String password) async{
    Map data = {
      "number" : phone,
      "password" : password,
    };
    
    
    var response = await crud.postData(AppLink.phoneLogin, data);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  postdataEmail(String email, String password) async{
    var response = await crud.postData(AppLink.emailLogin, {
      "email" : email,
      "password" : password,
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}
