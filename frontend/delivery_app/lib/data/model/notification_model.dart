class NotificationModel {
  String? title;
  String? body;
  bool? isNew;
  Map? messagedata;
  DateTime? createdAt;

  NotificationModel(
    {this.title,
    this.body,
    this.isNew = true,
    this.createdAt,
    this.messagedata});

  NotificationModel.fromJson(Map json) {
    title = json['title'] ?? '';
    body = json['body'] ?? '';
    isNew = json["is_new"] ?? false;
    messagedata = json["messagedata"] ?? {};
     try {
      createdAt = DateTime.parse(json['created_at'] ?? ''); // Default to empty string if 'created_at' is missing
    } catch (e) {
      createdAt = DateTime.now(); // If parsing fails, fallback to the current time
    }
  }

  Map toJson(){
    final Map data = {};
    data['title'] = title;
    data['body'] = body;
    data["is_new"] = isNew;
    data["messagedata"] = messagedata;
    data["created_at"] = createdAt?.toIso8601String();
    return data;
  }

}