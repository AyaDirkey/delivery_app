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

  ProductModel(
    {this.id,
    this.name,
    this.images,
    this.nameAr,
    this.description,
    this.descriptionAr,
    this.price,
    this.discount,
    this.quantity}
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
    quantity = json['quantity'];
    demandedQuantity = json['demandedQuantity'];
    totalPrice = json['totalPrice'];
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
    return data;
  }

}