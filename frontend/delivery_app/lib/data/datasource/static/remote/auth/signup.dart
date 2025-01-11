import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class SignupData {
  Crud crud;
  SignupData(this.crud);
  postdata(String firstName, String lastName, String email, String phone, String password, String fcm) async{
    var response = await crud.postData(AppLink.signup, {
      "first_name" : firstName,
      "last_name" : lastName,
      "email" : email,
      "number" : phone,
      "password" : password,
      "fcm_token": fcm
    });
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}