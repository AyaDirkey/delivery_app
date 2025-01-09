class UserModel {
  int? id;
  String? firstName;
  String? lastName;
  String? number;
  String? image;
  

  UserModel(
    {this.id, 
    this.firstName,
    this.lastName,
    this.number,
    this.image,
    }
  );

  UserModel.fromJson(Map json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    number = json['number'];
    image = json['image']?[0]["path"];
  }

  Map toJson(){
    final Map data = {};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['number'] = number;
    return data;
  }

}