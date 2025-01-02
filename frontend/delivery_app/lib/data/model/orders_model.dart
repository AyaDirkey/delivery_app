import 'package:frontend/data/model/location_model.dart';

class OrdersModel {
  int? id;
  String? status;
  String? payMethod;
  double? totalPrice;
  LocationModel? locationModel;

  OrdersModel(
    {this.id, 
    this.status,
    this.payMethod,
    this.totalPrice,
    this.locationModel}
  );

  OrdersModel.fromJson(Map json) {
    id = json['id'];
    status = json['status'];
    payMethod = json['pay_method'];
    totalPrice = json['total_price']?.toDouble();
    if(json['location'] != null){
      locationModel = LocationModel.fromJson(json['location']);
    }
  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['status'] = status;
    data['pay_method'] = payMethod;
    data['total_price'] = totalPrice;
    data["location"] = locationModel;
    return data;
  }

}