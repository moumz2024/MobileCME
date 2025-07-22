
import 'dart:convert';
import 'package:awesome_notifications/awesome_notifications.dart' as aw;
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:prospectra/screens/menu/calendar/models/customevent.dart';
import 'package:prospectra/screens/menu/notification/models/NotificationModel.dart';

// class ApiHandler {
//   static const String baseUrl = "https://snake-moving-dory.ngrok-free.app";

//   static Future<List<NotificationModel>> fetchNotificationsFromBackend() async {
//   final response = await http.get(
//     Uri.parse('https://snake-moving-dory.ngrok-free.app/api/'),
//     headers: {'Content-Type': 'application/json'},
//   );

//   if (response.statusCode == 200) {
//     final List<dynamic> data = jsonDecode(response.body);
//     return data.map((item) => NotificationModel.fromJson(item)).toList();
//   } else {
//     debugPrint('❌ Failed to fetch notifications: ${response.body}');
//     return [];
//   }
// }


// }


class ApiHandler {
  static const String baseUrl = 'https://snake-moving-dory.ngrok-free.app/api/notifications';

  // POST notification
  static Future<bool> addNotification(NotificationModel notification) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(notification.toJson()),
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      print('Error posting notification: $e');
      return false;
    }
  }

  // GET all notifications
  static Future<List<NotificationModel>> fetchNotifications() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        return jsonList.map((json) => NotificationModel.fromJson(json)).toList();
      } else {
        print('Failed to load notifications. Code: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error fetching notifications: $e');
      return [];
    }
  }
}