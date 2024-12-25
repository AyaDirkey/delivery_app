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
  int? quantity;
  int? demandedQuantity;
  double? totalPrice;
  int? isFavorite;
  CategoriesModel? categoriesModel;
  ShopModel? shopModel;

  ProductModel(
    {this.id,
    this.name,
    this.images,
    this.nameAr,
    this.description,
    this.descriptionAr,
    this.price,
    this.discount,
    this.quantity,
    this.isFavorite,
    this.categoriesModel,
    this.shopModel}
  );

  ProductModel.fromJson(Map json, {CategoriesModel? category, ShopModel? shop}) {
    id = json['id'];
    name = json['name'];
    nameAr = json['arabic_name'];
    description = json['description'];
    descriptionAr = json['arabic_description'];
    images = json['images'];
    price = json['price'].toDouble();
    discount = json['discount'].toDouble();
    quantity = json['quantity'];
    demandedQuantity = json['demandedQuantity'];
    totalPrice = json['totalPrice'];
    isFavorite = json['is_favorite'];
    if(json['category'] != null){
      categoriesModel = CategoriesModel.fromJson(json['category']);
    }
    else if(category != null){
      categoriesModel = category;
    }
    if(json['shop'] != null){
      shopModel = ShopModel.fromJson(json['shop']);
    }
    else if(shop != null){
      shopModel = shop;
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
    data['category'] = categoriesModel!.toJson();
    data['shop'] = shopModel!.toJson();
    return data;
  }

}