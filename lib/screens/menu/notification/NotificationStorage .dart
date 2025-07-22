import 'dart:convert';
import 'package:prospectra/screens/menu/notification/models/NotificationModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationStorage {
  static const _key = 'notification_history';

  static Future<void> saveNotification(NotificationModel notification) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = await getNotifications();
    existing.insert(0, notification); // latest on top
    final jsonList = existing.map((n) => n.toMap()).toList();
    await prefs.setString(_key, jsonEncode(jsonList));
  }

  static Future<List<NotificationModel>> getNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);
    if (jsonString == null) return [];
    final List<dynamic> jsonList = jsonDecode(jsonString);
    return jsonList.map((map) => NotificationModel.fromMap(map)).toList();
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
