

class NotificationModels {
  final String title;
  final String body;
  final data;
  final String datetime;

  NotificationModels({
    required this.data,
    required this.title,
    required this.body,required this.datetime
});

  factory NotificationModels.fromJson(Map<String, dynamic> json) {
    return NotificationModels(
      title: json["title"] ?? "",
      body: json["body"] ?? "",
      data: json["data"],
      datetime: json["datetime"] ?? "",
    );
  }

  Map<String,dynamic>toMap(){
    return {
      "title":title,
      "body":body,
      "data":data,
      "datetime":datetime
    };
  }
}