// class NotificationModel {
//   final String title;
//   final String body;
//   final DateTime timestamp;

//   NotificationModel({
//     required this.title,
//     required this.body,
//     required this.timestamp,
//   });
class NotificationModel {
  final String title;
  final String body;
  final DateTime timestamp;

  NotificationModel({
    required this.title,
    required this.body,
    required this.timestamp,
  });


  Map<String, dynamic> toMap() => {
        'title': title,
        'body': body,
        'timestamp': timestamp.toIso8601String(),
      };

  factory NotificationModel.fromMap(Map<String, dynamic> map) => NotificationModel(
        title: map['title'],
        body: map['body'],
        timestamp: DateTime.parse(map['timestamp']),
      );

       factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      title: json['title'],
      body: json['body'],
      timestamp: DateTime.parse(json['scheduledTime']),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
      'scheduledTime': timestamp.toIso8601String(), // Backend expects ISO format
    };
  }
}
