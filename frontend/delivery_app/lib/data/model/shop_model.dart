class ShopModel {
  int? id;
  String? name;
  String? image;

  ShopModel(
    {this.id,
    this.name,
    this.image}
  );

  ShopModel.fromJson(Map json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['name'] = name;
    data['image'] = image;
    return data;
  }

}