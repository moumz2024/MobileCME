import 'dart:ui';

import 'package:calendar_cc/flutter_calendar_event.dart';
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/contacts/models/contact.dart';

// class CustomEvent extends FlutterCalenderEvent {
//   final List<Contact> participants;
//   final String type; // ✅ Keep type here
//   final String? pdfPath; // <-- New nullable field for PDF file path

//   CustomEvent({
//     required String title,
//     required DateTime startTime,
//     required DateTime endTime,
//     this.participants = const [],
//     required this.type,
//     this.pdfPath, // <-- Optional PDF path
//     Color? color,
//     String? description,
//     bool isAllDay = false,
//     bool isMultiDay = false,
//     bool isDone = false,
//   }) : super(
//           title,
//           startTime: startTime,
//           endTime: endTime,
//           color: color,
//           description: description ?? '',
//           isAllDay: isAllDay,
//           isMultiDay: isMultiDay,
//           isDone: isDone,
//         );
// }
Color _parseColor(String? hexColor) {
  try {
    if (hexColor == null || hexColor.isEmpty) return Colors.greenAccent;
    if (hexColor.length == 6) hexColor = 'FF$hexColor'; // Add opacity if missing
    return Color(int.parse(hexColor, radix: 16));
  } catch (_) {
    return Colors.greenAccent; // Fallback if parsing fails
  }
}
class CustomEvent {
  final List<Contact> participants;
  final String? pdfPath;
  final String title;
  final String? description;
  final String type;
  final DateTime startTime;
  final DateTime endTime;
  final bool isAllDay;
  final bool isMultiDay;
  final bool isDone;
  final Color? color;

  CustomEvent({
    required this.title,
    this.description,
    this.participants = const [],
    required this.type,
    this.pdfPath, // <-- Optional PDF path
    required this.startTime,
    required this.endTime,
    this.color,
    this.isAllDay = false,
    this.isMultiDay = false,
    this.isDone = false,
  });
CustomEvent copyWith({
    String? title,
    DateTime? startTime,
    DateTime? endTime,
    List<Contact>? participants,
    String? type,
    String? pdfPath,
    Color? color,
    String? description,
    bool? isAllDay,
    bool? isMultiDay,
    bool? isDone,
  }) {
    return CustomEvent(
      title: title ?? this.title,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      participants:  this.participants,
      type: type ?? this.type,
      pdfPath: pdfPath ?? this.pdfPath,
      color: color ?? this.color,
      description: description ?? this.description,
      isAllDay: isAllDay ?? this.isAllDay,
      isMultiDay: isMultiDay ?? this.isMultiDay,
      isDone: isDone ?? this.isDone,
    );
  }

  factory CustomEvent.fromJson(Map<String, dynamic> json) => CustomEvent(
        title: json['title'],
        description: json['description'],
        type: json['type'],
        startTime: DateTime.parse(json['startTime']),
        endTime: DateTime.parse(json['endTime']),
        isAllDay: json['isAllDay'],
        isMultiDay: json['isMultiDay'],
        isDone: json['isDone'],
        color: _parseColor(json['color']),//json['color'] != null ? _colorFromHex(json['color']) : null,
      );


  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'type': type,
        'startTime': startTime.toIso8601String(),
        'endTime': endTime.toIso8601String(),
        'isAllDay': isAllDay,
        'isMultiDay': isMultiDay,
        'isDone': isDone,
        'color': color != null ? '#${color!.value.toRadixString(16).substring(2)}' : null,
      };

  static Color _colorFromHex(String hex) {
    hex = hex.replaceFirst('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }
}
