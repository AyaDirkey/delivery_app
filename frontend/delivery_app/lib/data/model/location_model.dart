class LocationModel {
  double? latitude;
  double? longtitude;
  String? city;
  String? street;

  LocationModel(
    {this.latitude,
    this.longtitude,
    this.city,
    this.street}
  );

  LocationModel.fromJson(Map json) {
    latitude = json['latitude'];
    longtitude = json['longtitude'];
    city = json['city'];
    street = json['street'];
  }

  Map toJson(){
    final Map data = {};
    data['latitude'] = latitude;
    data['longtitude'] = longtitude;
    data['city'] = city;
    data['street'] = street;
    return data;
  }

}