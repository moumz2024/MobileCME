// import 'package:flutter/material.dart';
// import 'package:syncfusion_flutter_calendar/calendar.dart';


// class AddEventPage extends StatefulWidget {
//   final DateTime initialDate;
//   AddEventPage({required this.initialDate});

//   @override
//   _AddEventPageState createState() => _AddEventPageState();
// }

// class _AddEventPageState extends State<AddEventPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _titleController = TextEditingController();
//   final _notesController = TextEditingController();

//   DateTime _startTime = DateTime.now();
//   DateTime _endTime = DateTime.now().add(Duration(hours: 1));
//   Color _selectedColor = Colors.tealAccent;

//   Future<void> _pickTime({required bool isStart}) async {
//     final picked = await showTimePicker(
//       context: context,
//       initialTime: TimeOfDay.fromDateTime(isStart ? _startTime : _endTime),
//     );
//     if (picked != null) {
//       setState(() {
//         final date = isStart ? _startTime : _endTime;
//         final newDateTime = DateTime(date.year, date.month, date.day, picked.hour, picked.minute);
//         if (isStart) {
//           _startTime = newDateTime;
//         } else {
//           _endTime = newDateTime;
//         }
//       });
//     }
//   }

//   void _saveEvent() {
//     if (_formKey.currentState!.validate()) {
//       final newAppointment = Appointment(
//         startTime: _startTime,
//         endTime: _endTime,
//         subject: _titleController.text,
//         notes: _notesController.text,
//         color: _selectedColor,
//       );
//       Navigator.pop(context, newAppointment);
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     _startTime = DateTime(widget.initialDate.year, widget.initialDate.month, widget.initialDate.day, 9, 0);
//     _endTime = _startTime.add(Duration(hours: 1));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Add Event"),
//         backgroundColor: Colors.cyan,
//         actions: [
//           IconButton(
//             icon: Icon(Icons.check),
//             onPressed: _saveEvent,
//           )
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               TextFormField(
//                 controller: _titleController,
//                 decoration: InputDecoration(labelText: 'Event Title'),
//                 validator: (value) => value == null || value.isEmpty ? 'Enter a title' : null,
//               ),
//               TextFormField(
//                 controller: _notesController,
//                 decoration: InputDecoration(labelText: 'Notes'),
//               ),
//               SizedBox(height: 16),
//               Row(
//                 children: [
//                   Text("Start Time: "),
//                   TextButton(
//                     onPressed: () => _pickTime(isStart: true),
//                     child: Text(TimeOfDay.fromDateTime(_startTime).format(context)),
//                   ),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Text("End Time: "),
//                   TextButton(
//                     onPressed: () => _pickTime(isStart: false),
//                     child: Text(TimeOfDay.fromDateTime(_endTime).format(context)),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16),
//               Text("Event Color"),
//               Wrap(
//                 spacing: 8,
//                 children: [
//                   Colors.tealAccent,
//                   Colors.lightBlueAccent,
//                   Colors.purpleAccent,
//                   Colors.orangeAccent,
//                 ].map((color) {
//                   return GestureDetector(
//                     onTap: () => setState(() => _selectedColor = color),
//                     child: CircleAvatar(
//                       backgroundColor: color,
//                       child: _selectedColor == color ? Icon(Icons.check, color: Colors.white) : null,
//                     ),
//                   );
//                 }).toList(),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }


import 'package:awesome_notifications/awesome_notifications.dart' as aw;
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/calendar/handlers/api_handler.dart' as apievent;
import 'package:prospectra/screens/menu/calendar/models/customevent.dart';
import 'package:prospectra/screens/menu/contacts/models/contact.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:multiselect_formfield/multiselect_formfield.dart';
import 'dart:math';

import 'package:prospectra/screens/menu/notification/FlutterLocalNotifications.dart';
import 'package:prospectra/screens/menu/notification/handlers/api_handler.dart';
import 'package:prospectra/screens/menu/notification/models/NotificationModel.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> with AutomaticKeepAliveClientMixin  {
  @override
  bool get wantKeepAlive => true;
  final _formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final descController = TextEditingController();
  DateTime? startDate;
  DateTime? endDate;
  List _myActivities = [];
  List<Contact> contacts = [];

  final List<dynamic> _allParticipants = [
    {"display": "Alice", "value": "Alice"},
    {"display": "Bob", "value": "Bob"},
    {"display": "Charlie", "value": "Charlie"},
  ];
final List<Color> predefinedColors = [
  Colors.tealAccent,
  Colors.lightBlueAccent,
  Colors.purpleAccent,
  Colors.orangeAccent,
  Colors.pinkAccent,
  Colors.greenAccent,
];

final List<String> _eventTypes = [
  'Visite sur site',
  'Appel téléphonique',
  'Appel vidéo',
];

String? _selectedEventType;


Color getRandomPredefinedColor() {
  final random = Random();
  return predefinedColors[random.nextInt(predefinedColors.length)];
}


  Future<void> pickDateTime({required bool isStart}) async {
    final now = DateTime.now();
    final initialDate = isStart ? now : (startDate ?? now);

    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            dialogBackgroundColor: Colors.white,
            colorScheme: ColorScheme.light(
              primary: Color(0xFF3FAE2A),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Color(0xFF3FAE2A)),
            ),
          ),
          child: child!,
        );
      },
    );

    if (date == null) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(now),
      builder: (dialogContext, child) {
      return Theme(
        data: Theme.of(dialogContext).copyWith(
          colorScheme: ColorScheme.light(
            primary: Color(0xFF3FAE2A),
            onPrimary: Colors.white,
          ),
          timePickerTheme: TimePickerThemeData(
            backgroundColor: Colors.white,
            dialBackgroundColor: Colors.green.shade50,
          ),
          dialogTheme: DialogThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(-20), // <-- Your custom radius
          ),
        ),
        ),
        child: child!,
      );
    },
    );

    if (time == null) return;

    final dateTime = DateTime(date.year, date.month, date.day, time.hour, time.minute);

    setState(() {
      if (isStart) {
        startDate = dateTime;
        if (endDate != null && endDate!.isBefore(startDate!)) {
          endDate = null;
        }
      } else {
        endDate = dateTime;
      }
    });
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text(
      message,
      style: TextStyle(color: Colors.white),
    ),
    backgroundColor: Colors.redAccent, // Dark gray like Android
    behavior: SnackBarBehavior.fixed, // Fixed to the bottom
    duration: Duration(seconds: 3),
  ),
);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          // Optional: Custom logic before popping
          Navigator.of(context).pop(result);
        }
      },
    child:
    SafeArea(
      top: false, // 👈 disables top padding
    child:
    Scaffold(
      appBar: PreferredSize(
    preferredSize: Size.fromHeight(kToolbarHeight),
    child: Material(
      elevation: 6,
      shadowColor: Colors.black.withOpacity(0.3),
      child:AppBar(
        elevation: 0, // default is 4; increase for stronger shadow
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // <- disables leading icon
        title: Padding(
          padding: EdgeInsets.symmetric(vertical:15),
        child:ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Initicon(
                text: "Asma AID",
                size: 40,
                style: TextStyle(fontSize: 14,),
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
      body: 
      Theme(
            data: Theme.of(context).copyWith(
              textSelectionTheme: TextSelectionThemeData(
                cursorColor: Color(0xFF3FAE2A), // green cursor
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: Color(0xFF3FAE2A), // green buttons
                ),
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF3FAE2A),
                  foregroundColor: Colors.white,
                ),
              ),
              dialogTheme: DialogThemeData(backgroundColor: Colors.white),
            ),
            child:
      Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                 controller: titleController,
                        cursorColor: Color(0xFF3FAE2A),
                        
                        decoration: InputDecoration(labelText: 'Titre',labelStyle: TextStyle(fontSize: 13),focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: Color(0xFF3FAE2A)),
    ),),
                validator: (value) => value == null || value.isEmpty
                    ? 'Veuillez entrer un titre'
                    : null,
              ),
              TextFormField(
                 controller: descController,
                        cursorColor: Color(0xFF3FAE2A),
                        decoration: InputDecoration(labelText: 'Description',labelStyle: TextStyle(fontSize: 13),focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: Color(0xFF3FAE2A)),
    ),),
              ),
              SizedBox(height: 16),
              DropdownButtonFormField2<String>(
  value: _selectedEventType,
  items: _eventTypes.map((type) {
    return DropdownMenuItem<String>(
      value: type,
      child: Text(type),
    );
  }).toList(),
  decoration: InputDecoration(
    labelText: 'Type d\'événement',
    labelStyle: TextStyle(fontSize: 13),
    focusedBorder: UnderlineInputBorder(
      borderSide: BorderSide(color: Color(0xFF3FAE2A)),
    ),
    fillColor:Colors.white,
  ),
  validator: (value) => value == null ? 'Veuillez sélectionner un type' : null,
  onChanged: (value) {
    setState(() {
      _selectedEventType = value;
    });
  },
),
SizedBox(height: 16),
              MultiSelectFormField(
                autovalidate: AutovalidateMode.disabled,
                chipBackGroundColor: Colors.green,
                chipLabelStyle: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
                checkBoxActiveColor: Colors.green,
                checkBoxCheckColor: Colors.white,
                dialogShapeBorder: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                ),
                title: Text("Participants"),
                dataSource: _allParticipants,
                textField: 'display',
                valueField: 'value',
                okButtonLabel: 'OK',
                cancelButtonLabel: 'CANCEL',
                hintWidget: Text('Please choose one or more'),
                initialValue: _myActivities,
                fillColor: Colors.green.shade50,
                onSaved: (value) {
                  if (value == null) return;
                  setState(() {
                    _myActivities = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.length == 0) {
                    return 'Veuillez sélectionner au moins un participant';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextButton(
                onPressed: () => pickDateTime(isStart: true),
                child: Text(startDate == null
                    ? 'Choisir date & heure de début'
                    : 'Début: $startDate'),
              ),
              TextButton(
                onPressed: () => pickDateTime(isStart: false),
                child: Text(endDate == null
                    ? 'Choisir date & heure de fin'
                    : 'Fin: $endDate'),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
     ),
     bottomNavigationBar:
      Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child:
     ElevatedButton(
     
                 onPressed: () async {
                   if (_formKey.currentState!.validate()) {
            _formKey.currentState!.save(); // 🔁 Triggers onSaved
            contacts = List.generate(
              _myActivities.length,
              (i) => Contact(
                name: _myActivities[i],
                surname: "surname",
                phone: "phone",
                email: "email",
                address: "address",
                city: "city",
                username: "username",
                company: "company",
              ),
            );
                   }

        if (startDate == null || endDate == null) {
          showError("Veuillez choisir les dates");
          return;
        }

        if (endDate!.isBefore(startDate!)) {
          showError("La date de fin doit être après la date de début");
          return;
        }
        
        
        ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Total: $contacts'
    ,
      style: TextStyle(color: Colors.white),
    ),
    backgroundColor: Colors.redAccent, // Dark gray like Android
    behavior: SnackBarBehavior.fixed, // Fixed to the bottom
    duration: Duration(seconds: 3),
  ),
);
        // final newEvent = CustomEvent(
        //   title:titleController.text,
        //   description: descController.text,
        //   startTime: startDate!,
        //   endTime: endDate!,
        //   color: getRandomPredefinedColor(),
        //   participants: contacts, 
        //   type:_selectedEventType!
        // );
        // Navigator.pop(context, newEvent);
        final newEvent = CustomEvent(
  title: titleController.text,
  description: descController.text,
  startTime: startDate!,
  endTime: endDate!,
  color: getRandomPredefinedColor(),
  participants: contacts,
  type: _selectedEventType!,
);

bool success = await apievent.ApiHandler.addEvent(newEvent);

if (success) {
  await scheduleEventNotification(newEvent);
  final notificationTime = newEvent.startTime.subtract(const Duration(minutes: 10));

  final notif = NotificationModel(
    title: newEvent.title,
    body: newEvent.description ?? 'Rappel de votre événement',
    timestamp: notificationTime,
  );

  await ApiHandler.addNotification(notif);
//   await ApiHandler.saveNotificationToBackend(
//   title: newEvent.title,
//   body: newEvent.description ?? 'Rappel de votre événement',
//   eventTime: newEvent.startTime,
// );

  // final nt = newEvent.startTime.subtract(Duration(minutes: 10));
  // print(nt);
  // showAndSaveNotification('Rappel : ${newEvent.title}', newEvent.description ?? 'Vous avez un événement bientôt', nt);
  Navigator.pop(context, newEvent);
} else {
  showError("Erreur lors de l'ajout de l'événement");
}

      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,//Color(0xFF4169E1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Ajouter", style: TextStyle(fontSize: 16, color: Colors.white,)),
      
     )
            ),
      ),
    ),
    ),
    );
  }
  int generateUniqueNotificationId() {
  return DateTime.now().millisecondsSinceEpoch.remainder(100000);
}
Future<void> scheduleEventNotification(CustomEvent event) async {
  final DateTime notifyTime = event.startTime.subtract(Duration(minutes: 10));
  final int notificationId = notifyTime.millisecondsSinceEpoch ~/ 1000;

  await aw.AwesomeNotifications().createNotification(
    content: aw.NotificationContent(
      id: notificationId,
      channelKey: 'calendar_channel',
      title: '⏰ Rappel Rendez-vous : ${event.title}',
      body: event.description ?? 'Événement dans 10 minutes',
      notificationLayout: aw.NotificationLayout.Default,
      displayOnForeground: true,
      displayOnBackground: true,
      // payload: {
      //   'eventId': event.id.toString(),
      // },
    ),
    schedule: aw.NotificationCalendar(
      year: notifyTime.year,
      month: notifyTime.month,
      day: notifyTime.day,
      hour: notifyTime.hour,
      minute: notifyTime.minute,
      second: 0,
      millisecond: 0,
      timeZone: await aw.AwesomeNotifications().getLocalTimeZoneIdentifier(),
      preciseAlarm: true,
    ),
  );
}


}




    // final overlay = Overlay.of(context);
    // final overlayEntry = OverlayEntry(
    //   builder: (context) => 
    //   Positioned(
    //     top: 60,
    //     left: 20,
    //     right: 20,
    //     child: Material(
    //       elevation: 4,
    //       borderRadius: BorderRadius.circular(12),
    //       color: Colors.red,
    //       child: Padding(
    //         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    //         child: Text(message, style: TextStyle(color: Colors.white)),
    //       ),
    //     ),
    //   ),
    // );

    // overlay.insert(overlayEntry);
    // Future.delayed(Duration(seconds: 3)).then((_) => overlayEntry.remove());


    //               Row(
//   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//   children: [
//     ElevatedButton(
//       onPressed: () {
//         Navigator.of(context).pop(); // Cancel the dialog
//       },
//       child: Text("Annuler"),
//     ),
//     ElevatedButton(
//       onPressed: () {
//         if (!_formKey.currentState!.validate()) return;

//         if (startDate == null || endDate == null) {
//           showError("Veuillez choisir les dates");
//           return;
//         }

//         if (endDate!.isBefore(startDate!)) {
//           showError("La date de fin doit être après la date de début");
//           return;
//         }

//         final newEvent = CustomEvent(
//           titleController.text,
//           description: descController.text,
//           startTime: startDate!,
//           endTime: endDate!,
//           color: Colors.blue,
//         );

//         widget.onAdd(newEvent);
//         Navigator.of(context).pop();
//       },
//       child: Text("Ajouter"),
//     ),
//   ],
// ),

              // ElevatedButton(
              //   onPressed: () {
              //     if (!_formKey.currentState!.validate()) return;

              //     if (startDate == null || endDate == null) {
              //       showError("Veuillez choisir les dates");
              //       return;
              //     }

              //     if (endDate!.isBefore(startDate!)) {
              //       showError("La date de fin doit être après la date de début");
              //       return;
              //     }

              //     final newEvent = CustomEvent(
              //       titleController.text,
              //       description: descController.text,
              //       startTime: startDate!,
              //       endTime: endDate!,
              //       color: Colors.blue,
              //     );

              //     widget.onAdd(newEvent);
              //     Navigator.of(context).pop();
              //   },
              //   child: Text("Ajouter"),
              // ),

              // final DateTime eventTime = newEvent.startTime; // e.g. from a datetime picker
//   final DateTime notifyTime = eventTime.subtract(Duration(minutes: 10));

//   // Save the event to your calendar or state
//   // saveEventToCalendar(
//   //   title: _titleController.text,
//   //   dateTime: eventTime,
//   // );

//   // Schedule a notification
//   scheduleEventNotification(
//     id: generateUniqueNotificationId(), // Make sure each ID is unique
//     title: 'Upcoming Event',
//     body: 'Your event "${newEvent.summary}" starts in 10 minutes.',
//     scheduledDateTime: notifyTime,
//   );

//   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//     content: Text('Event saved and notification scheduled!'),
//   ));
        // // widget.onAdd(newEvent);