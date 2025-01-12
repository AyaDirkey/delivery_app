import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class LogoutData {
  Crud crud;
  LogoutData(this.crud);
  postdata(String token) async{
    var response = await crud.postData(AppLink.phoneLogin, {}, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}
