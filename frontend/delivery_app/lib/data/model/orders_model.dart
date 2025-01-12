import 'package:frontend/data/model/location_model.dart';
import 'package:frontend/data/model/user_model.dart';

class OrdersModel {
  int? id;
  String? status;
  String? payMethod;
  double? totalPrice;
  LocationModel? locationModel;
  UserModel? userModel;
  UserModel? driver;

  DateTime? created;
  DateTime? modified;

  OrdersModel(
    {this.id, 
    this.status,
    this.payMethod,
    this.totalPrice,
    this.locationModel,
    this.created,
    this.modified,
    this.userModel,
    this.driver
    }
  );

  OrdersModel.fromJson(Map json) {
    id = json['id'];
    status = json['status'];
    payMethod = json['pay_method'];
    totalPrice = json['total_price']?.toDouble();
    if(json['location'] != null){
      locationModel = LocationModel.fromJson(json['location']);
    }
    if(json['user'] != null){
      userModel = UserModel.fromJson(json['user']);
    }
    if(json['driver'] != null){
      driver = UserModel.fromJson(json['driver']);
    }
  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['status'] = status;
    data['pay_method'] = payMethod;
    data['total_price'] = totalPrice;
    data["location"] = locationModel?.toJson();
    data["user"] = userModel?.toJson();
     data["driver"] = driver?.toJson();
    return data;
  }

}