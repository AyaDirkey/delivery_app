class LocationModel {
  int? id;
  double? latitude;
  double? longtitude;
  String? city;
  String? street;

  LocationModel(
    {this.id,
    this.latitude,
    this.longtitude,
    this.city,
    this.street}
  );

  LocationModel.fromJson(Map json) {
    id = json["id"];
    latitude = json['latitude'];
    longtitude = json['longitude'];
    city = json['city'];
    street = json['street'];
  }

  Map toJson(){
    final Map data = {};
    data['latitude'] = latitude;
    data['longitude'] = longtitude;
    data['city'] = city;
    data['street'] = street;
    return data;
  }

}