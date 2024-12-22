class ProductModel {
  int? id;
  String? name;
  String? image;
  double? price;
  double? discount;
  int? quantity;
  int? demandedQuantity;
  double? totalPrice;

  ProductModel(
    {this.id,
    this.name,
    this.image,
    this.price,
    this.discount,
    this.quantity}
  );

  ProductModel.fromJson(Map json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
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
    data['image'] = image;
    data['price'] = price;
    data['discount'] = discount;
    data['quantity'] = quantity;
    data['demandedQuantity'] = demandedQuantity;
    data['totalPrice'] = totalPrice;
    return data;
  }

}