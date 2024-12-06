import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class VerfiyCodeSignUpData {
  Crud crud;
  VerfiyCodeSignUpData(this.crud);
  postdata(String email, String code) async{
    var response = await crud.postData(AppLink.login, {
      "email" : email,
      "code" : code,
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}