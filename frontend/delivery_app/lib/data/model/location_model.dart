class LocationModel {
  int? id;
  double? latitude;
  double? longitude;
  String? city;
  String? street;

  LocationModel(
    {this.id,
    this.latitude,
    this.longitude,
    this.city,
    this.street}
  );

  LocationModel.fromJson(Map json) {
    id = json["id"];
    latitude = json['latitude'];
    longitude = json['longitude'];
    city = json['city'];
    street = json['street'];
  }

  Map toJson(){
    final Map data = {};
    data['latitude'] = latitude;
    data['longitude'] = longitude;
    data['city'] = city;
    data['street'] = street;
    return data;
  }

}