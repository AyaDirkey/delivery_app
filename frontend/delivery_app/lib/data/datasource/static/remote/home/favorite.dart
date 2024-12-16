import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class FavoriteData {
  Crud crud;
  FavoriteData(this.crud);
  addFavorite(int userid, int productid, String token) async{
    var response = await crud.postData(AppLink.addFavorite, {
      "data" :{
        "user_id" : userid,
        "product_id" : productid,
      }
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
  removeFavorite(int userid, int productid, String token) async{
    var response = await crud.postData(AppLink.removeFavorite, {
      "data" :{
        "user_id" : userid,
        "product_id" : productid,
      }
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}