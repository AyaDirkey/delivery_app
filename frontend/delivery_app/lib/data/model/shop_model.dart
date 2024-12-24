class ShopModel {
  int? id;
  String? name;
  String? nameAr;
  String? description;
  String? descriptionAr;
  List? images;

  ShopModel(
    {this.id,
    this.name,
    this.images,
    this.nameAr,
    this.description,
    this.descriptionAr}
  );

  ShopModel.fromJson(Map json) {
    id = json['id'];
    name = json['name'];
    nameAr = json['arabic_name'];
    description = json['description'];
    descriptionAr = json['arabic_description'];
    images = json['images'];
  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['name'] = name;
    data['arabic_name'] = nameAr;
    data['description'] = description;
    data['arabic_description'] = descriptionAr;
    data['images'] = images;
    return data;
  }

}