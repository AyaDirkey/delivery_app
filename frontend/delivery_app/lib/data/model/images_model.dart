class ImagesModel {
  int? id;
  String? path;
  int? shopId;
  int? categoryId;
  int? userId;
  int? productId;

  ImagesModel(
    {this.id,
    this.path,
    this.shopId,
    this.categoryId,
    this.userId,
    this.productId,

    }
  );

  ImagesModel.fromJson(Map json) {
    id = json['id'];
    path = json['path'];
    shopId = json['shop_id'];
    categoryId = json['category_id'];
    userId = json['user_id'];
    productId = json['product_id'];

  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['path'] = path;
    data['shop_id'] = shopId;
    data['category_id'] = categoryId;
    data['user_id'] = userId;
    data['product_id'] = productId;
    return data;
  }

}