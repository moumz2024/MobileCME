// import 'package:flutter/material.dart';
// import 'package:prospectra/screens/menu/calendar/addevent.dart';
// import 'package:prospectra/screens/menu/calendar/handlers/api_handler.dart';
// import 'package:prospectra/screens/menu/calendar/models/customevent.dart';
// import 'package:prospectra/screens/menu/calendar/details.dart';
// import 'package:flutter_initicon/flutter_initicon.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/data/latest.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;

// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

// void scheduleEventNotification({
//   required int id,
//   required String title,
//   required String body,
//   required DateTime scheduledDateTime,
// }) async {
//   const androidDetails = AndroidNotificationDetails(
//     'event_channel_id',
//     'Event Notifications',
//     importance: Importance.max,
//     priority: Priority.high,
//     showWhen: true,
//   );

//   const platformDetails = NotificationDetails(android: androidDetails);

//   await flutterLocalNotificationsPlugin.zonedSchedule(
//     id,
//     title,
//     body,
//     tz.TZDateTime.from(scheduledDateTime, tz.local),
//     platformDetails,
//     androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
//     matchDateTimeComponents: DateTimeComponents.dateAndTime,
//   );
// }

// class CalendarHomePage extends StatefulWidget {
//   const CalendarHomePage({super.key});

//   @override
//   State<CalendarHomePage> createState() => _CalendarScreenState();
// }

// class _CalendarScreenState extends State<CalendarHomePage> with AutomaticKeepAliveClientMixin {
//   @override
//   bool get wantKeepAlive => true;

//   late final ValueNotifier<List<CustomEvent>> _selectedEvents;
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;

//   int generateUniqueNotificationId() {
//     return DateTime.now().millisecondsSinceEpoch.remainder(100000);
//   }

//   Map<DateTime, List<CustomEvent>> get eventsByDate {
//     Map<DateTime, List<CustomEvent>> map = {};
//     for (final event in eventList) {
//       final dateKey = DateTime(
//         event.startTime.year,
//         event.startTime.month,
//         event.startTime.day,
//       );
//       map.putIfAbsent(dateKey, () => []).add(event);
//     }
//     return map;
//   }

//   // final List<CustomEvent> eventList = [
//   //   CustomEvent(
//   //     title: 'MultiDay Event A',
//   //     description: 'test desc',
//   //     startTime: DateTime.now().add(Duration(hours: 1)),
//   //     endTime: DateTime.now().add(Duration(days: 2)),
//   //     color: Colors.orange,
//   //     isMultiDay: true,
//   //     type: "Visite sur site",
//   //   ),
//   //   CustomEvent(
//   //     title: 'Normal Event D',
//   //     description: 'test desc',
//   //     startTime: DateTime.now().add(Duration(hours: 3)),
//   //     endTime: DateTime.now().add(Duration(hours: 5)),
//   //     color: Colors.indigo,
//   //     type: "Visite sur site",
//   //   ),
//   // ];

// List<CustomEvent> eventList = [];


//   // @override
//   // void initState() {
//   //   super.initState();
//   //   tz.initializeTimeZones();
//   //   _selectedDay = _focusedDay;
//   //   _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
//   // }

// @override
// void initState() {
//   super.initState();
//   tz.initializeTimeZones();
//   _selectedDay = _focusedDay;
//   _selectedEvents = ValueNotifier([]);

//   loadEvents();
// }

// void loadEvents() async {
//   try {
//     final fetchedEvents = await EventApiService.fetchEvents();
//     setState(() {
//       eventList = fetchedEvents;
//       _selectedEvents.value = _getEventsForDay(_selectedDay!);
//     });
//   } catch (e) {
//     showFloatingError('Error fetching events');
//   }
// }


//   List<CustomEvent> _getEventsForDay(DateTime day) {
//     final dateKey = DateTime(day.year, day.month, day.day);
//     return eventsByDate[dateKey] ?? [];
//   }

//   @override
//   void dispose() {
//     _selectedEvents.dispose();
//     super.dispose();
//   }

//   void showFloatingError(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         behavior: SnackBarBehavior.floating,
//         backgroundColor: Colors.red,
//         duration: Duration(seconds: 3),
//         margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     super.build(context);
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(kToolbarHeight),
//         child: Material(
//           elevation: 6,
//           shadowColor: Colors.black.withOpacity(0.3),
//           child: AppBar(
//             elevation: 0,
//             backgroundColor: Colors.white,
//             automaticallyImplyLeading: false,
//             title: Padding(
//               padding: EdgeInsets.symmetric(vertical: 15),
//               child: ListTile(
//                 contentPadding: EdgeInsets.zero,
//                 leading: Initicon(
//                   text: "Asma AID",
//                   size: 40,
//                   style: TextStyle(fontSize: 14),
//                   backgroundColor: Colors.green,
//                 ),
//                 title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
//                 subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
//               ),
//             ),
//           ),
//         ),
//       ),
//       backgroundColor: Color(0xFFF8F9FB),
//       body: Column(
//         children: [
//           TableCalendar<CustomEvent>(
//             firstDay: DateTime.utc(2020, 1, 1),
//             lastDay: DateTime.utc(2030, 12, 31),
//             focusedDay: _focusedDay,
//             selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
//             onDaySelected: (selectedDay, focusedDay) {
//               setState(() {
//                 _selectedDay = selectedDay;
//                 _focusedDay = focusedDay;
//               });
//               _selectedEvents.value = _getEventsForDay(selectedDay);
//             },
//             eventLoader: _getEventsForDay,
//             calendarStyle: CalendarStyle(
//               todayDecoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
//               selectedDecoration: BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
//               markerDecoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
//               markerMargin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
//               markersAlignment: Alignment.bottomCenter,
//               markerSize: 5,
//               markersMaxCount: 3,
//             ),
//             headerStyle: HeaderStyle(formatButtonVisible: false, titleCentered: true),
//           ),
//           const SizedBox(height: 8.0),
//           Expanded(
//             child: ValueListenableBuilder<List<CustomEvent>>(
//               valueListenable: _selectedEvents,
//               builder: (context, events, _) {
//                 if (events.isEmpty) {
//                   return Center(child: Text('No events for this day.'));
//                 }
//                 return ListView.builder(
//                   itemCount: events.length,
//                   itemBuilder: (context, index) {
//                     final event = events[index];
//                     return ListTile(
//                       leading: CircleAvatar(
//                         backgroundColor: event.color ?? Colors.grey,
//                       ),
//                       title: Text(event.title),
//                       subtitle: Text(
//                         '${event.startTime.hour.toString().padLeft(2, '0')}:${event.startTime.minute.toString().padLeft(2, '0')}'
//                         ' - ${event.endTime.hour.toString().padLeft(2, '0')}:${event.endTime.minute.toString().padLeft(2, '0')}',
//                       ),
//                       trailing: Icon(Icons.event),
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => EventDetailsPage(event: event),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           final newEvent = await Navigator.push<CustomEvent>(
//             context,
//             MaterialPageRoute(builder: (context) => AddEventPage()),
//           );

//           if (newEvent != null) {
//             setState(() {
//               eventList.add(newEvent);
//               if (_selectedDay != null &&
//                   isSameDay(_selectedDay, newEvent.startTime)) {
//                 _selectedEvents.value = _getEventsForDay(_selectedDay!);
//               }
//             });

//             final notificationTime = newEvent.startTime.subtract(Duration(minutes: 10));
//             if (notificationTime.isAfter(DateTime.now())) {
//               scheduleEventNotification(
//                 id: generateUniqueNotificationId(),
//                 title: 'Upcoming Event',
//                 body: '${newEvent.title} starts in 10 minutes.',
//                 scheduledDateTime: notificationTime,
//               );
//               ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//                 content: Text('Notification scheduled for: $notificationTime'),
//               ));
//             }
//           }
//         },
//         shape: CircleBorder(),
//         backgroundColor: Color(0xFF3FAE2A),
//         child: Icon(Icons.add_outlined, color: Colors.white),
//       ),
//     );
//   }
// }






import 'dart:convert';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:prospectra/screens/menu/calendar/addevent.dart';
import 'package:prospectra/screens/menu/calendar/models/customevent.dart';
import 'package:prospectra/screens/menu/calendar/details.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:prospectra/screens/menu/notification/FlutterLocalNotifications.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
const _apiBase = "https://snake-moving-dory.ngrok-free.app/api/Events";

void scheduleEventNotification({
  required int id,
  required String title,
  required String body,
  required DateTime scheduledDateTime,
}) async {
  const androidDetails = AndroidNotificationDetails(
    'event_channel_id',
    'Event Notifications',
    importance: Importance.max,
    priority: Priority.high,
    showWhen: true,
  );
  const platformDetails = NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.zonedSchedule(
    id,
    title,
    body,
    tz.TZDateTime.from(scheduledDateTime, tz.local),
    platformDetails,
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    matchDateTimeComponents: DateTimeComponents.dateAndTime,
  );
}

class CalendarHomePage extends StatefulWidget {
  const CalendarHomePage({super.key});
  @override
  _CalendarScreenState createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarHomePage> with AutomaticKeepAliveClientMixin {
  @override bool get wantKeepAlive => true;

  late final ValueNotifier<List<CustomEvent>> _selectedEvents;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  List<CustomEvent> eventList = [];
  bool isLoading = false;

  int generateUniqueNotificationId() => DateTime.now().millisecondsSinceEpoch.remainder(100000);

  Map<DateTime, List<CustomEvent>> get eventsByDate {
    final Map<DateTime, List<CustomEvent>> map = {};
    for (var event in eventList) {
      final dateKey = DateTime(event.startTime.year, event.startTime.month, event.startTime.day);
      map.putIfAbsent(dateKey, () => []).add(event);
    }
    return map;
  }
Future<void> testNotification() async {
  await scheduleEventNotification(
    id: 123,
    title: 'Test',
    body: 'Ceci est un test',
    scheduledDateTime: DateTime.now().add(Duration(seconds: 5)),
  );
}

Future<void> scheduleEventNotification({
  required int id,
  required String title,
  required String body,
  required DateTime scheduledDateTime,
}) async {
  final androidDetails = AndroidNotificationDetails(
    'event_channel_id',
    'Événements',
    channelDescription: 'Notifications des événements',
    importance: Importance.max,
    priority: Priority.high,
    visibility: NotificationVisibility.public,
  );

  final notificationDetails = NotificationDetails(android: androidDetails);

  await flutterLocalNotificationsPlugin.zonedSchedule(
    id,
    title,
    body,
    tz.TZDateTime.from(scheduledDateTime, tz.local), // ✅ timezone safe
    notificationDetails,
    // androidAllowWhileIdle: true,
    // uiLocalNotificationDateInterpretation:
    //     UILocalNotificationDateInterpretation.absoluteTime,
    matchDateTimeComponents: DateTimeComponents.dateAndTime,
     androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle, // ✅ REQUIRED
  );
}


  @override
  void initState() {
    super.initState();
    tz.initializeTimeZones();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier([]);
    // _loadEvents();
    _fetchEvents();
    // _reloadEventsFromDB();
    // testNotification();
    // showAndSaveNotification(
    //   "Hello there",
    //   "Are you Okay?",
    //   DateTime.now()
    // );
//     AwesomeNotifications().createNotification(
//   content: NotificationContent(
//     id: 12345,
//     channelKey: 'calendar_channel',
//     title: 'Test Event',
//     body: 'This is a test notification at ${DateTime.now()}',
//   ),
// );

  }
//   Future<void> _reloadEventsFromDB() async {
//   setState(() => isLoading = true);

//   try {
//     final newEvents = await _loadEvents(); // Your API or DB call
//     setState(() {
//       eventsByDate.clear();
//       eventsByDate.addAll(newEvents);
//       _selectedEvents.value = _getEventsForDay(_selectedDay!);
//       isLoading = false;
//     });
//   } catch (e) {
//     print('Erreur lors du chargement des événements: $e');
//     setState(() => isLoading = false);
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Erreur de chargement des événements")),
//     );
//   }
// }

Future<void> _fetchEvents() async {
  setState(() {
    isLoading = true;
  });

  try {
    await _loadEvents(); // <-- Your API loading logic
  } catch (e) {
    _showError("Erreur lors du chargement");
  }

  setState(() {
    isLoading = false;
  });
}
  Future<void> _loadEvents() async {
    // setState(() => isLoading = true);
    try {
      final res = await http.get(Uri.parse(_apiBase));
      if (res.statusCode == 200) {
        final List data = jsonDecode(res.body);
        eventList = data.map((e) => CustomEvent.fromJson(e)).toList();

        setState(() {
          _selectedEvents.value = _getEventsForDay(_selectedDay!);
        });

        // Schedule notifications for upcoming
        eventList.forEach((e) {
          final notifTime = e.startTime.subtract(Duration(minutes: 10));
          if (notifTime.isAfter(DateTime.now())) {
            scheduleEventNotification(
              id: generateUniqueNotificationId(),
              title: 'Upcoming: ${e.title}',
              body: '${e.description}',
              scheduledDateTime: notifTime,
            );
          }
        });
      } else {
        _showError("Erreur: téléchargement évènements (${res.statusCode})");
      }
    } catch (ex) {
       print("Exception: $ex"); // Add this
      _showError("Erreur réseau / chargement");
    }
  }

  List<CustomEvent> _getEventsForDay(DateTime day) {
    final key = DateTime(day.year, day.month, day.day);
    return eventsByDate[key] ?? [];
  }

  void _showError(String msg) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating, backgroundColor: Colors.red),
  );

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Material(
          elevation: 6,
          shadowColor: Colors.black.withOpacity(0.3),
          child: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            automaticallyImplyLeading: false,
            title: Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Initicon(
                  text: "Asma AID",
                  size: 40,
                  style: TextStyle(fontSize: 14),
                  backgroundColor: Colors.green,
                ),
                title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
                subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
              ),
            ),
          ),
        ),
      ),
      backgroundColor: Color(0xFFF8F9FB),
      body: isLoading
        ? Center(child: CircularProgressIndicator(color: Colors.green))
        : Column(
        children: [
          TableCalendar<CustomEvent>(
            firstDay: DateTime.utc(2020,1,1),
            lastDay: DateTime.utc(2030,12,31),
            focusedDay: _focusedDay,
            selectedDayPredicate: (d) => isSameDay(_selectedDay, d),
            onDaySelected: (sd, fd) {
              setState(() {
                _selectedDay = sd;
                _focusedDay = fd;
                _selectedEvents.value = _getEventsForDay(sd);
              });
            },
            eventLoader: _getEventsForDay,
            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(color: Colors.orange, shape: BoxShape.circle),
              selectedDecoration: BoxDecoration(color: Colors.blue, shape: BoxShape.circle),
              markerDecoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
              markerMargin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
              markersAlignment: Alignment.bottomCenter,
              markerSize: 5,
              markersMaxCount: 3,
            ),
            headerStyle: HeaderStyle(formatButtonVisible: false, titleCentered: true),
          ),
          const SizedBox(height:8),
          Expanded(
            child: ValueListenableBuilder<List<CustomEvent>>(
              valueListenable: _selectedEvents,
              builder: (c, events, _) {
                if (events.isEmpty) return Center(child: Text('Aucun événement ce jour.'));
                return ListView.builder(
                  itemCount: events.length,
                  itemBuilder: (c,i){
                    final ev = events[i];
                    return ListTile(
                      leading: CircleAvatar(backgroundColor: ev.color ?? Colors.grey),
                      title: Text(ev.title),
                      subtitle: Text('${ev.startTime.hour.toString().padLeft(2,'0')}:${ev.startTime.minute.toString().padLeft(2,'0')} - ' +
                                        '${ev.endTime.hour.toString().padLeft(2,'0')}:${ev.endTime.minute.toString().padLeft(2,'0')}'),
                      trailing: Icon(Icons.event),
                      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EventDetailsPage(event: ev))),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
  //     floatingActionButton: FloatingActionButton(
  // onPressed: () async {
  //    final newEvent = await Navigator.push<CustomEvent>(
  //     context,
  //     MaterialPageRoute(builder: (_) => AddEventPage()),
  //   );

    // if (newEv != null) {
    //   setState(() {
    //     eventList.add(newEv);
    //     if (isSameDay(_selectedDay, newEv.startTime)) {
    //       _selectedEvents.value = _getEventsForDay(_selectedDay!);
    //     }
    //   });

    //   final added = await http.post(
    //     Uri.parse(_apiBase),
    //     headers: {'Content-Type': 'application/json'},
    //     body: jsonEncode(newEv.toJson()),
    //   );

    //   if (added.statusCode != 201) {
    //     _showError("Erreur lors de l'ajout");
    //   } else {
    //     final nt = newEv.startTime.subtract(Duration(minutes: 10));
        
    //     if (nt.isAfter(DateTime.now())) {
    //       // print(nt);
    //       // showAndSaveNotification('Rappel : ${newEv.title}', newEv.description ?? 'Vous avez un événement bientôt', nt);
    //       // await scheduleEventNotification(
    //       //   id: generateUniqueNotificationId(),
    //       //   title: 'Rappel : ${newEv.title}',
    //       //   body: newEv.description ?? 'Vous avez un événement bientôt',
    //       //   scheduledDateTime: nt,
    //       // );
    //     }
    //   }
    // }
  //   if (newEvent != null) {
  //     // Add it to your event list/map
  //     setState(() {
  //       eventsByDate[newEvent.startTime] = [...eventsByDate[newEvent.startTime] ?? [], newEvent];

  //       // If it's for the selected day, update the selected events list
  //       if (isSameDay(newEvent.startTime, _selectedDay)) {
  //         _selectedEvents.value = _getEventsForDay(_selectedDay!);
  //       }
  //     });
  //   }
  // },
  floatingActionButton: FloatingActionButton(
  onPressed: () async {
    final result  = await Navigator.push<CustomEvent>(
      context,
      MaterialPageRoute(builder: (_) => AddEventPage()),
    );
if (result != null) {
      // Refresh from DB when returning
      await _fetchEvents();//_reloadEventsFromDB();
    }
    // if (newEvent != null) {
    //   final dayKey = DateTime.utc(
    //     newEvent.startTime.year,
    //     newEvent.startTime.month,
    //     newEvent.startTime.day,
    //   );

    //   // Add the new event to your events map
    //   if (eventsByDate.containsKey(dayKey)) {
    //     eventsByDate[dayKey]!.add(newEvent);
    //   } else {
    //     eventsByDate[dayKey] = [newEvent];
    //   }

    //   // Refresh selected events if it's for the selected day
    //   if (isSameDay(_selectedDay, dayKey)) {
    //     _selectedEvents.value = _getEventsForDay(_selectedDay!);
    //   }

    //   setState(() {}); // Rebuild the calendar markers
    // }
  },
  backgroundColor: Color(0xFF3FAE2A),
  child: Icon(Icons.add_outlined, color: Colors.white),
),

      // floatingActionButton: FloatingActionButton(
      //   onPressed: () async {
      //     final newEv = await Navigator.push<CustomEvent>(context, MaterialPageRoute(builder: (_) => AddEventPage()));
      //     if (newEv != null) {
      //       setState(() {
      //         eventList.add(newEv);
      //         if (isSameDay(_selectedDay, newEv.startTime)) _selectedEvents.value = _getEventsForDay(_selectedDay!);
      //       });
      //       final added = await http.post(
      //         Uri.parse(_apiBase),
      //         headers: {'Content-Type': 'application/json'},
      //         body: jsonEncode(newEv.toJson()),
      //       );
      //       if (added.statusCode != 201) _showError("Erreur lors de l'ajout");
      //       else {
      //         final nt = newEv.startTime.subtract(Duration(minutes:10));
      //         if (nt.isAfter(DateTime.now())) {
      //           scheduleEventNotification(
      //           id:generateUniqueNotificationId(),
      //           title:'Upcoming: ${newEv.title}',
      //           body:newEv.description!,
      //           scheduledDateTime: nt,
      //         );
      //         }
      //       }
      //     }
      //   },
      //   backgroundColor: Color(0xFF3FAE2A),
      //   child: Icon(Icons.add_outlined, color: Colors.white),
      // ),
    );
  }
}










// import 'package:flutter/material.dart';
// import 'package:prospectra/screens/menu/calendar/addevent.dart';
// import 'package:prospectra/screens/menu/calendar/handlers/api_handler.dart';
// import 'package:prospectra/screens/menu/calendar/models/customevent.dart';
// import 'package:prospectra/screens/menu/calendar/details.dart';
// import 'package:flutter_initicon/flutter_initicon.dart';
// import 'package:table_calendar/table_calendar.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/timezone.dart' as tz;

// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// void scheduleEventNotification({
//   required int id,
//   required String title,
//   required String body,
//   required DateTime scheduledDateTime,
// }) async {
//   const AndroidNotificationDetails androidPlatformChannelSpecifics =
//       AndroidNotificationDetails(
//     'event_channel_id',
//     'Event Notifications',
//     importance: Importance.max,
//     priority: Priority.high,
//     showWhen: true,
//   );

//   const NotificationDetails platformChannelSpecifics =
//       NotificationDetails(android: androidPlatformChannelSpecifics);

//   await flutterLocalNotificationsPlugin.zonedSchedule(
//   id,
//   title,
//   body,
//   tz.TZDateTime.from(scheduledDateTime, tz.local),
//   const NotificationDetails(
//     android: AndroidNotificationDetails(
//       'event_channel',
//       'Event Notifications',
//       importance: Importance.max,
//       priority: Priority.high,
//     ),
//   ),
//   androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
// );
// }


// class CalendarHomePage extends StatefulWidget {
//   const CalendarHomePage({super.key});

//   @override
//   State<CalendarHomePage> createState() => _CalendarScreenState();
// }

// class _CalendarScreenState extends State<CalendarHomePage> with AutomaticKeepAliveClientMixin  {
//   @override
//   bool get wantKeepAlive => true;
//  late final ValueNotifier<List<CustomEvent>> _selectedEvents;
//   DateTime _focusedDay = DateTime.now();
//   DateTime? _selectedDay;

//  int generateUniqueNotificationId() {
//   return DateTime.now().millisecondsSinceEpoch.remainder(100000);
// }


//   Map<DateTime, List<CustomEvent>> get eventsByDate {
//     Map<DateTime, List<CustomEvent>> map = {};
//     for (final event in eventList) {
      
//       final dateKey = DateTime(
//         event.startTime.year,
//         event.startTime.month,
//         event.startTime.day,
//       );
//       if (map[dateKey] == null) {
//         map[dateKey] = [event];
//       } else {
//         map[dateKey]!.add(event);
//       }

//     }
//     return map;
//   }

//   @override
//   void initState() {
//     super.initState();
//     _selectedDay = _focusedDay;
//     _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
//      _handleNewDate(
//       DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
//     );
//     _fetchAndScheduleNotifications();
//   }
// void _fetchAndScheduleNotifications() async {
//   try {
//     final events = await fetchUpcomingEventsFromApi();
//     for (var event in events) {
//       final id = generateUniqueNotificationId();
//       final notifyTime = event.startTime.subtract(Duration(minutes: 10));

//       if (notifyTime.isAfter(DateTime.now())) {
//         scheduleEventNotification(
//           id: id,
//           title: 'Upcoming Event',
//           body: '${event.summary} starts in 10 minutes.',
//           scheduledDateTime: notifyTime,
//         );
//       }
//     }
//   } catch (e) {
//     showFloatingError('Error loading remote events');
//   }
// }
//   List<CustomEvent> _getEventsForDay(DateTime day) {
//     final dateKey = DateTime(day.year, day.month, day.day);
//     return eventsByDate[dateKey] ?? [];
//   }

//   @override
//   void dispose() {
//     _selectedEvents.dispose();
//     super.dispose();
//   }

//   final List<CustomEvent> eventList = [
//     CustomEvent(
//       title:'MultiDay Event A',
//       description: 'test desc',
//       startTime: DateTime(
//           DateTime.now().year, DateTime.now().month, DateTime.now().day, 10, 0),
//       endTime: DateTime(DateTime.now().year, DateTime.now().month,
//           DateTime.now().day + 2, 12, 0),
//       color: Colors.orange,
//       isMultiDay: true,
//       type: "Visite sur site"
//     ),
//     CustomEvent(
//       title:'Event X',
//       description: 'test desc',
//       startTime: DateTime(DateTime.now().year, DateTime.now().month,
//           DateTime.now().day, 10, 30),
//       endTime: DateTime(DateTime.now().year, DateTime.now().month,
//           DateTime.now().day, 11, 30),
//       color: Colors.lightGreen,
//       isAllDay: false,
//       isDone: true,
//       type: "Visite sur site"
//     ),
//     CustomEvent(
//       title:'Allday Event B',
//       description: 'test desc',
//       startTime: DateTime(DateTime.now().year, DateTime.now().month,
//           DateTime.now().day - 2, 14, 30),
//       endTime: DateTime(DateTime.now().year, DateTime.now().month,
//           DateTime.now().day + 2, 17, 0),
//       color: Colors.pink,
//       isAllDay: true,
//       type: "Visite sur site"
//     ),
//     CustomEvent(
//       title:'Normal Event D',
//       description: 'test desc',
//       startTime: DateTime(DateTime.now().year, DateTime.now().month,
//           DateTime.now().day, 14, 30),
//       endTime: DateTime(
//           DateTime.now().year, DateTime.now().month, DateTime.now().day, 17, 0),
//       color: Colors.indigo,
//       type: "Visite sur site"
//     ),
//     CustomEvent(
//       title:'Normal Event E',
//       description: 'test desc',
//       startTime: DateTime(
//           DateTime.now().year, DateTime.now().month, DateTime.now().day, 7, 45),
//       endTime: DateTime(
//           DateTime.now().year, DateTime.now().month, DateTime.now().day, 9, 0),
//       color: Colors.indigo,
//       type: "Visite sur site"
//     ),
//   ];

// void showFloatingError(String message) {
//   ScaffoldMessenger.of(context).showSnackBar(
//     SnackBar(
//       content: Text(message),
//       behavior: SnackBarBehavior.floating,
//       backgroundColor: Colors.red,
//       duration: Duration(seconds: 3),
//       margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//     ),
//   );
// }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//     preferredSize: Size.fromHeight(kToolbarHeight),
//     child: Material(
//       elevation: 6,
//       shadowColor: Colors.black.withOpacity(0.3),
//       child:AppBar(
//         elevation: 0, // default is 4; increase for stronger shadow
//         backgroundColor: Colors.white,
//         automaticallyImplyLeading: false, // <- disables leading icon
//         title: Padding(
//           padding: EdgeInsets.symmetric(vertical:15),
//         child:ListTile(
//           contentPadding: EdgeInsets.zero,
//           leading: Initicon(
//                 text: "Asma AID",
//                 size: 40,
//                 style: TextStyle(fontSize: 14,),
//                 backgroundColor: Colors.green,
//               ),
//           title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
//           subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
//         ),
//         ),
//       ),
//     ),
//       ),
//       backgroundColor: Color(0xFFF8F9FB),
//       // backgroundColor: Colors.white,
//       body: 
//       Column(
//         children: [
//           TableCalendar<CustomEvent>(
//             firstDay: DateTime.utc(2020, 1, 1),
//             lastDay: DateTime.utc(2030, 12, 31),
//             focusedDay: _focusedDay,
//             selectedDayPredicate: (day) =>
//                 isSameDay(_selectedDay, day),
//             onDaySelected: (selectedDay, focusedDay) {
//               setState(() {
//                 _selectedDay = selectedDay;
//                 _focusedDay = focusedDay;
//               });
//               _selectedEvents.value = _getEventsForDay(selectedDay);
//             },
//             eventLoader: _getEventsForDay,
//             calendarStyle: CalendarStyle(
//               todayDecoration: BoxDecoration(
//                 color: Colors.orange,
//                 shape: BoxShape.circle,
//               ),
//               selectedDecoration: BoxDecoration(
//                 color: Colors.blue,
//                 shape: BoxShape.circle,
//               ),
//               markerDecoration: BoxDecoration(
//                 color: Colors.black,
//                 shape: BoxShape.circle,
//               ),
//               markerMargin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
//               markersAlignment: Alignment.bottomCenter,
//               markerSize: 5,
//               markersMaxCount: 3,
//             ),
//             headerStyle: HeaderStyle(
//               formatButtonVisible: false,
//               titleCentered: true,
//             ),
//           ),
//           const SizedBox(height: 8.0),
//           Expanded(
//             child: ValueListenableBuilder<List<CustomEvent>>(
//               valueListenable: _selectedEvents,
//               builder: (context, events, _) {
//                 if (events.isEmpty) {
//                   return Center(child: Text('No events for this day.'));
//                 }
//                 return ListView.builder(
//                   itemCount: events.length,
//                   itemBuilder: (context, index) {
//                     final event = events[index];
//                     return ListTile(
//                       leading: CircleAvatar(
//                         backgroundColor: event.color ?? Colors.grey,
//                       ),
//                       title: Text(event.summary),
//                       subtitle: Text(
//                         '${event.startTime.hour.toString().padLeft(2, '0')}:${event.startTime.minute.toString().padLeft(2, '0')}'
//                         ' - ${event.endTime.hour.toString().padLeft(2, '0')}:${event.endTime.minute.toString().padLeft(2, '0')}',
//                       ),
//                       trailing: Icon(Icons.event),
//                       onTap: () {
//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => EventDetailsPage(event: event),
//     ),
//   );
// },
//                     );
                    
//                   },
                  
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
   
//       floatingActionButton: FloatingActionButton(
//     onPressed: () async {
//   final newEvent = await Navigator.push<CustomEvent>(
//     context,
//     MaterialPageRoute(
//       builder: (context) => AddEventPage(
//       ),
//     ),
//   );

//   if (newEvent != null) {
//   setState(() {
//     eventList.add(newEvent);
//     if (_selectedDay != null &&
//         isSameDay(_selectedDay, newEvent.startTime)) {
//       _selectedEvents.value = _getEventsForDay(_selectedDay!);
//     }
//   });
// }
// if (newEvent != null) {
//   final notificationTime = newEvent.startTime.subtract(Duration(minutes: 10));
//   if (notificationTime.isAfter(DateTime.now())) {
//     scheduleEventNotification(
//       id: generateUniqueNotificationId(),
//       title: 'Upcoming Event',
//       body: '${newEvent.summary} starts in 10 minutes.',
//       scheduledDateTime: notificationTime,
//     );
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//     content: Text('Event saved and notification scheduled in : $notificationTime !'),
//   ));
//   }
// }

// },
// shape: CircleBorder(),
//     backgroundColor: Color(0xFF3FAE2A),
//     child: Icon(Icons.add_outlined, color: Colors.white),
  
//       ),
//     );
//   }
//   void _handleNewDate(date) {
//     debugPrint('Date selected: $date');
//   }
// }


// //   @override
// //   void initState() {
// //     super.initState();
// //     // Force selection of today on first load, so that the list of today's events gets shown.
// //     _handleNewDate(
// //       DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day),
// //     );
// //     _myActivities = [];
// //     _myActivitiesResult = '';
// //   }

// // onPressed: () {
//     //   // Your custom logic here (e.g. add event)
//     //   // print("Ajouter un évènement");
//     //    _showAddEventDialog(context);
//     // },

//     //  onAdd: (newEvent) {
//         //   setState(() {
//         //     eventList.add(newEvent);
//         //   });
//         //  },


//         //   () {
//   // Navigator.push(
//   //   context,
//   //   MaterialPageRoute(
//   //     builder: (context) => AddEventPage(
//   //       onAdd: (newEvent) {
//   //         setState(() {
//   //           eventList.add(newEvent);
//   //         });
//   //       },
//   //     ),
//   //   ),
//   // );
//   //   },


// //   void _showAddEventDialog(BuildContext context) {
// //   final _formKey = GlobalKey<FormState>();
// //   final TextEditingController titleController = TextEditingController();
// //   final TextEditingController descController = TextEditingController();

// //   DateTime? startDate;
// //   DateTime? endDate;

// //  List _selectedParticipants = [];

// //   final List<dynamic> _allParticipants = [
// //     {"display": "Alice", "value": "Alice"},
// //     {"display": "Bob", "value": "Bob"},
// //     {"display": "Charlie", "value": "Charlie"},
// //   ];
// //   List<String> selectedParticipants = [];


// // }