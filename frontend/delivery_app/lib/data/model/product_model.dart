import 'package:frontend/data/model/categories_model.dart';
import 'package:frontend/data/model/shop_model.dart';

class ProductModel {
  int? id;
  String? name;
  String? nameAr;
  String? description;
  String? descriptionAr;
  List? images;
  double? price;
  double? discount;
  double? finalPrice;
  int? quantity;
  int? demandedQuantity;
  double? totalPrice;
  int? isFavorite;
  CategoriesModel? categoriesModel;
  ShopModel? shopModel;
  double? orderPrice;

  ProductModel(
    {this.id,
    this.name,
    this.images,
    this.nameAr,
    this.description,
    this.descriptionAr,
    this.price,
    this.discount,
    this.finalPrice,
    this.quantity,
    this.isFavorite,
    this.categoriesModel,
    this.shopModel,
    this.orderPrice}
  );

  ProductModel.fromJson(Map json) {
    id = json['id'];
    name = json['name'];
    nameAr = json['arabic_name'];
    description = json['description'];
    descriptionAr = json['arabic_description'];
    images = json['images'];
    price = json['price'].toDouble();
    discount = json['discount'].toDouble();
    finalPrice = price! * (100 - discount!) / 100;
    quantity = json['quantity'];
    demandedQuantity = json['demandedQuantity'];
    totalPrice = json['totalPrice'];
    isFavorite = json['is_favourite'];
    if(json['category'] != null){
      categoriesModel = CategoriesModel.fromJson(json['category']);
    }
    if(json['shop'] != null){
      shopModel = ShopModel.fromJson(json['shop']);
    }
  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['name'] = name;
    data['arabic_name'] = nameAr;
    data['description'] = description;
    data['arabic_description'] = descriptionAr;
    data['images'] = images;
    data['price'] = price;
    data['discount'] = discount;
    data['quantity'] = quantity;
    data['demandedQuantity'] = demandedQuantity;
    data['totalPrice'] = totalPrice;
    data['is_favourite'] = isFavorite;
    data['category'] = categoriesModel!.toJson();
    data['shop'] = shopModel!.toJson();
    return data;
  }

}