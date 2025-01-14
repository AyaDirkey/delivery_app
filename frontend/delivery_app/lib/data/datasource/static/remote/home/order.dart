import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class OrderData {
  Crud crud;
  OrderData(this.crud);

  storeOrder(int? id, List products, Map location, String payMethod ,String token) async{
    Map data = {
      "products": products,
      "location": location,
      "pay_method": payMethod,
    };
    if(id != null){
      data["id"] = id;
    }
    var response = await crud.postData(AppLink.storeOrder, data, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

   getOrders(String token, {String? url}) async{
     String link = "";
    if(url != null){
      link = url;
    }
    else{
      link = AppLink.getOrders;
    }
    var response = await crud.postData(link, {
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  showOrder(int id, String token, {String? url}) async{
    String link = "";
    if(url != null){
      link = url;
    }
    else{
      link = AppLink.showOrder;
    }
    var response = await crud.postData(link, {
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

  driverIndex(String token, {String? url}) async{
    String link = "";
    if(url != null){
      link = url;
    }
    else{
      link = AppLink.driverIndex;
    }
    var response = await crud.postData(link, {
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  orderHistory(String token, {String? url}) async{
    String link = "";
    if(url != null){
      link = url;
    }
    else{
      link = AppLink.orderHistory;
    }
    var response = await crud.postData(link, {
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  showAcceptedOrders(String token, {String? url}) async{
    String link = "";
    if(url != null){
      link = url;
    }
    else{
      link = AppLink.showAcceptedOrders;
    }
    var response = await crud.postData(link, {
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  pickOrder(int id, String token) async{
    var response = await crud.postData(AppLink.pickOrder, {
      'id': id
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

  updateOrderStatus(int id, String status, String token) async{
    var response = await crud.postData(AppLink.updateOrderStatus, {
      'id': id,
      'status': status
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}