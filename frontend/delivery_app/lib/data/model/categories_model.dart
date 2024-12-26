class CategoriesModel {
  int? id;
  String? name;
  String? nameAr;
  List? images;

  CategoriesModel(
    {this.id,
    this.name,
    this.nameAr,
    this.images}
  );

  CategoriesModel.fromJson(Map json) {
    id = json['id'];
    name = json['name'];
    nameAr = json['arabic_name'];
    images = json['images'];
  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['name'] = name;
    data['images'] = images;
    data['arabic_name'] = nameAr;
    return data;
  }

}