class NotificationModel {
  String? title;
  String? body;
  bool? isNew;
  DateTime? createdAt;

  NotificationModel(
    {this.title,
    this.body,
    this.isNew = true,
    this.createdAt,});

  NotificationModel.fromJson(Map json) {
    title = json['title'];
    body = json['body'];
    isNew = json["is_new"];
    createdAt =  DateTime.parse(json["created_at"]);
  }

  Map toJson(){
    final Map data = {};
    data['title'] = title;
    data['body'] = body;
    data["is_new"] = isNew;
    data["created_at"] = createdAt?.toIso8601String();
    return data;
  }

}