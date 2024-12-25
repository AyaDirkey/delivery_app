import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class ShopsData {
  Crud crud;
  ShopsData(this.crud);
  getShops() async{
    var response = await crud.postData(AppLink.shops, {});
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  showShop(int id, String token) async{
    var response = await crud.postData(AppLink.showshop, {
      "id" : "$id"
    ,}, token: token);
    print("token *************** $token");
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}