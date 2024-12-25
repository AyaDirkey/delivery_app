class CategoriesModel {
  int? id;
  String? name;
  List? images;

  CategoriesModel(
    {this.id,
    this.name,
    this.images}
  );

  CategoriesModel.fromJson(Map json) {
    id = json['id'];
    name = json['name'];
    images = json['images'];
  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['name'] = name;
    data['images'] = images;
    return data;
  }

}