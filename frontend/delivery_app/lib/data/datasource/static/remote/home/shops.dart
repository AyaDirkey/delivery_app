import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class ShopsData {
  Crud crud;
  ShopsData(this.crud);
  getShops({String? url}) async{
    String link = "";
    if(url != null){
      link += url;
    }
    else{
      link = AppLink.shops;
    }
    var response = await crud.postData(link, {});
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  showShop(int id, String token, {String? url}) async{
    String link = "";
    if(url != null){
      link += url;
    }
    else{
      link = AppLink.showshop;
    }
    var response = await crud.postData(link, {
      "id" : "$id"
    ,}, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}