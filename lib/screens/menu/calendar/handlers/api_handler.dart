// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:prospectra/screens/menu/calendar/models/customevent.dart';

// Future<List<CustomEvent>> fetchUpcomingEventsFromApi() async {
//   final response = await http.get(Uri.parse('https://snake-moving-dory.ngrok-free.app/api/events/upcoming'));

//   if (response.statusCode == 200) {
//     final List data = json.decode(response.body);
//     return data.map((e) => CustomEvent(
//       title: e['title'],
//       startTime: DateTime.parse(e['startTime']),
//       endTime: DateTime.parse(e['endTime']),
//       description: e['description'],
//       type: e['type'],
//       isAllDay: e['isAllDay'],
//       isMultiDay: e['isMultiDay'],
//       isDone: e['isDone'],
//     )).toList();
//   } else {
//     throw Exception('Failed to load events');
//   }
// }


// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:prospectra/screens/menu/calendar/models/customevent.dart';

// class EventApiService {
//   static const baseUrl = 'http://your-server-ip:port/api/events'; // adjust

//   static Future<List<CustomEvent>> fetchEvents() async {
//     final response = await http.get(Uri.parse(baseUrl));
//     if (response.statusCode == 200) {
//       final List<dynamic> data = jsonDecode(response.body);
//       return data.map((e) => CustomEvent.fromJson(e)).toList();
//     } else {
//       throw Exception('Failed to load events');
//     }
//   }

//   static Future<bool> postEvent(CustomEvent event) async {
//     final response = await http.post(
//       Uri.parse(baseUrl),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode(event.toJson()),
//     );
//     return response.statusCode == 201;
//   }
// }



import 'dart:convert';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:prospectra/screens/menu/calendar/models/customevent.dart';

class ApiHandler {
  static const String baseUrl = "https://snake-moving-dory.ngrok-free.app";

  static Future<bool> addEvent(CustomEvent event) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/Events'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer YOUR_JWT_TOKEN', // if needed
      },
      body: jsonEncode({
        "title": event.title,
        "description": event.description,
        "startTime": event.startTime.toIso8601String(),
        "endTime": event.endTime.toIso8601String(),
        "type": event.type,
        "participants": event.participants.map((c) => c.name).toList(),
      }),
    );

    return response.statusCode == 201;
  }



  static Future<void> saveNotificationToBackend({
  required String title,
  required String body,
  required DateTime eventTime,
}) async {
  final notificationTime = eventTime.subtract(const Duration(minutes: 10));

  final payload = {
    'title': title,
    'body': body,
    'scheduledTime': notificationTime.toIso8601String(),
  };

  final response = await http.post(
    Uri.parse('https://your-api.com/api/notifications'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode(payload),
  );

  if (response.statusCode != 200) {
    debugPrint('❌ Failed to save notification to backend: ${response.body}');
  }
}

}
