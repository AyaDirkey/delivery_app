import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class OrderData {
  Crud crud;
  OrderData(this.crud);

  storeOrder(List products, Map location, String payMethod ,String token) async{
    var response = await crud.postData(AppLink.storeOrder, {
      "products": products,
      "location": location,
      "pay_method": payMethod
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

   getOrders(String token) async{
    var response = await crud.postData(AppLink.getOrders, {
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  showOrder(int id, String token) async{
    var response = await crud.postData(AppLink.showOrder, {
      'id': id
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  cancelOrder(int id, String token) async{
    var response = await crud.postData(AppLink.cancelOrder, {
      'id': id
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}