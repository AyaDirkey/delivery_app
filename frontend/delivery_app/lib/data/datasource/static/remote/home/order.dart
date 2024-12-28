import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class OrderData {
  Crud crud;
  OrderData(this.crud);

  addOrder() async{
    var response = await crud.postData(AppLink.categories, {});
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

   getOrders(int id, String token) async{
    var response = await crud.postData(AppLink.showCategory, {
      "id" : "$id"
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}