import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class UserData {
  Crud crud;
  UserData(this.crud);
  getFavorites(String token) async{
    var response = await crud.postData(AppLink.favorites, {}, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}