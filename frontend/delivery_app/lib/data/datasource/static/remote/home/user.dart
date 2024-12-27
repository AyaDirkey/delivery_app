import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class UserData {
  Crud crud;
  UserData(this.crud);
  getFavorites(String token) async{
    var response = await crud.postData(AppLink.favorites, {}, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
  addFavorite(int productid, String token) async{
    var response = await crud.postData(AppLink.addFavorite, {
        "id" : "$productid",
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
  removeFavorite(int productid, String token) async{
    var response = await crud.postData(AppLink.removeFavorite, {
        "id" : "$productid",
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
  search(String word, String token) async{
    var response = await crud.postData(AppLink.search, {
        "word" : word,
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}