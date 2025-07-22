import 'package:prospectra/screens/menu/notification/NotificationStorage%20.dart';
import 'package:prospectra/screens/menu/notification/models/NotificationModel.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> showAndSaveNotification(String title, String body, DateTime nt) async {
  final androidDetails = AndroidNotificationDetails(
    'channel_id',
    'Channel Name',
    importance: Importance.high,
    priority: Priority.high,
    when: nt.millisecondsSinceEpoch, // 👈 This sets the timestamp
  showWhen: true, // 👈 Ensures timestamp is shown
  );

  final platformDetails = NotificationDetails(android: androidDetails);
  

  await flutterLocalNotificationsPlugin.show(
    DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique ID
    title,
    body,
    platformDetails,
  );

  final notification = NotificationModel(
    title: title,
    body: body,
    timestamp: nt,
  );

  await NotificationStorage.saveNotification(notification);
}
