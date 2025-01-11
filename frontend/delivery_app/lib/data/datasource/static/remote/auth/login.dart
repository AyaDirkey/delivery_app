import 'package:frontend/core/class/crud.dart';
import 'package:frontend/core/services/services.dart';
import 'package:frontend/linkapi.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postdataPhone(String phone, String password) async{
    Map data = {
      "number" : phone,
      "password" : password,
      "fcm_token": "eHSSALMDTgK4xh8OiRNfDt:APA91bFJBDo4VExKx_8FI9V9y09UUJSCaCFR3C36mnMlHcvum-loWbfemHsrsa3aI-_Rlpx-Bu4-ngXCXcEER4HmuT7qqXFwcjy91OuueOZmlu-gl4VY1Mw"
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
