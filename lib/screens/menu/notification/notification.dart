// import 'package:flutter/material.dart';
// import 'package:flutter_app/screens/menu/notification/NotificationStorage%20.dart';
// import 'package:flutter_app/screens/menu/notification/models/NotificationModel.dart';
// import 'package:intl/intl.dart';

// class NotificationsListScreen extends StatefulWidget {
//   const NotificationsListScreen({Key? key}) : super(key: key);

//   @override
//   State<NotificationsListScreen> createState() => _NotificationsListScreenState();
// }

// class _NotificationsListScreenState extends State<NotificationsListScreen> {
//   List<NotificationModel> _notifications = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadNotifications();
//   }

//   Future<void> _loadNotifications() async {
//     final items = await NotificationStorage.getNotifications();
//     setState(() => _notifications = items);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Notifications History')),
//       body: _notifications.isEmpty
//           ? Center(child: Text("No notifications yet."))
//           : ListView.builder(
//               padding: EdgeInsets.all(12),
//               itemCount: _notifications.length,
//               itemBuilder: (context, index) {
//                 final n = _notifications[index];
//                 return Card(
//                   margin: EdgeInsets.only(bottom: 10),
//                   child: ListTile(
//                     title: Text(n.title),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(n.body),
//                         SizedBox(height: 4),
//                         Text(
//                           DateFormat('MMM d, yyyy – h:mm a').format(n.timestamp),
//                           style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//     );
//   }
// }


 // Future<void> _loadNotifications() async {
  //   final items = await NotificationStorage.getNotifications();
  //   setState(() => _notifications = items);
  // }
  
// Future<void> _loadNotifications() async {
//   final receivedNotifications =
//       await aw.AwesomeNotifications().listScheduledNotifications();

//   final items = receivedNotifications.map((n) {
//     final schedule = n.schedule;
//     final timestamp = schedule != null
//         ? schedule.toScheduledDateTime()
//         : DateTime.now();

//     return NotificationModel(
//       title: n.content?.title ?? 'Notification',
//       body: n.content?.body ?? '',
//       timestamp: timestamp,
//     );
//   }).toList();

//   setState(() => _notifications = items);
// }









import 'package:awesome_notifications/awesome_notifications.dart' as aw;
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/notification/NotificationStorage%20.dart';
import 'package:prospectra/screens/menu/notification/handlers/api_handler.dart';
import 'package:prospectra/screens/menu/notification/models/NotificationModel.dart';
import 'package:intl/intl.dart';

class NotificationsListScreen extends StatefulWidget {
  const NotificationsListScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsListScreen> createState() => _NotificationsListScreenState();
}

class _NotificationsListScreenState extends State<NotificationsListScreen> {
  List<NotificationModel> _notifications = [];
  String _activeFilter = 'All';
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    _fetchNotifications();
  }

  void _showError(String msg) => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(msg), behavior: SnackBarBehavior.floating, backgroundColor: Colors.red),
  );

Future<void> _fetchNotifications() async {
  setState(() {
    isLoading = true;
  });

  try {
    await _loadNotifications(); // <-- Your API loading logic
  } catch (e) {
    _showError("Erreur lors du chargement");
  }

  setState(() {
    isLoading = false;
  });
}
Future<void> _loadNotifications() async {
  final items = await ApiHandler.fetchNotifications();
  setState(() => _notifications = items);
}




  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    // final todayNotifications = _notifications.where((n) =>
    //   n.timestamp.year == today.year &&
    //   n.timestamp.month == today.month &&
    //   n.timestamp.day == today.day
    // ).toList();
    final now = DateTime.now();
final startOfToday = DateTime(now.year, now.month, now.day);
final startOfTomorrow = startOfToday.add(const Duration(days: 1));
final endOfToday = startOfTomorrow;

final todayNotifications = _notifications.where((n) {
  final t = n.timestamp;
  return t.isAfter(startOfToday) && t.isBefore(endOfToday);
}).toList();

final upcomingNotifications = _notifications.where((n) {
  return n.timestamp.isAfter(endOfToday);
}).toList();

final pastNotifications = _notifications.where((n) {
  return n.timestamp.isBefore(startOfToday);
}).toList();


// final todayNotifications = _notifications.where((n) {
//   final t = n.timestamp;
//   return t.isAfter(startOfToday) && t.isBefore(endOfToday);
// }).toList();


    // final earlierNotifications = _notifications.where((n) =>
    //   !(n.timestamp.year == today.year &&
    //     n.timestamp.month == today.month &&
    //     n.timestamp.day == today.day)
    // ).toList();

    // final isToday = _activeFilter == 'Today';

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FB),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF4B4B4B)),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            color: Color(0xFF1A1A1A),
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: isLoading
        ? Center(child: CircularProgressIndicator(color: Colors.green))
        : Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: _notifications.isEmpty
            ? const Center(child: Text("No notifications yet."))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter Chips
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => setState(() => _activeFilter = 'All'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: _activeFilter == 'All'
                                ? const Color(0xFFE3E5FF)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'All',
                            style: TextStyle(
                              color: _activeFilter == 'All'
                                  ? const Color(0xFF4F5BD5)
                                  : const Color(0xFF6B7280),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      GestureDetector(
                        onTap: () => setState(() => _activeFilter = 'Today'),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                          decoration: BoxDecoration(
                            color: _activeFilter == 'Today'
                                ? const Color(0xFFE3E5FF)
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Today',
                            style: TextStyle(
                              color: _activeFilter == 'Today'
                                  ? const Color(0xFF4F5BD5)
                                  : const Color(0xFF6B7280),
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Notifications Section
                  Expanded(
                    child: 
                    ListView(
  children: [
    if (todayNotifications.isNotEmpty) ...[
      const Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text('Aujourd\'hui', style: sectionTitleStyle),
      ),
      ...todayNotifications.map((n) => _NotificationItem(
            title: n.title,
            description: n.body,
            date: n.timestamp,
            showDot: false,
            bgColor: const Color(0xFFE9F5F0),
            iconBgColor: const Color(0xFFD6EDE3),
            iconPath: '',
          )),
      const SizedBox(height: 16),
    ],
    if (upcomingNotifications.isNotEmpty) ...[
      const Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text('Plus tard', style: sectionTitleStyle),
      ),
      ...upcomingNotifications.map((n) => _NotificationItem(
            title: n.title,
            description: n.body,
            date: n.timestamp,
            showDot: false,
            bgColor: const Color(0xFFFDF7E3),
            iconBgColor: const Color(0xFFF9E0A8),
            iconPath: '',
          )),
      const SizedBox(height: 16),
    ],
    if (pastNotifications.isNotEmpty) ...[
      const Padding(
        padding: EdgeInsets.only(bottom: 8),
        child: Text('Plus tôt', style: sectionTitleStyle),
      ),
      ...pastNotifications.map((n) => _NotificationItem(
            title: n.title,
            description: n.body,
            date: n.timestamp,
            showDot: false,
            bgColor: const Color(0xFFFBEAEA),
            iconBgColor: const Color(0xFFF1C0C0),
            iconPath: '',
          )),
    ],
  ],
)

                    // ListView(
                    //   children: [
                    //     if (isToday && todayNotifications.isNotEmpty) ...[
                    //       const Padding(
                    //         padding: EdgeInsets.only(bottom: 8),
                    //         child: Text(
                    //           'Aujourd\'hui',
                    //           style: TextStyle(
                    //             color: Color(0xFF1A1A1A),
                    //             fontWeight: FontWeight.w600,
                    //             fontSize: 14,
                    //           ),
                    //         ),
                    //       ),
                    //       ...todayNotifications.map((n) => _NotificationItem(
                    //             title: n.title,
                    //             description: n.body,
                    //             date: n.timestamp,
                    //             showDot: false,
                    //             bgColor: const Color(0xFFE9F5F0),
                    //             iconBgColor: const Color(0xFFD6EDE3),
                    //             iconPath: '',
                    //           )),
                    //     ] else if (!isToday) ...[
                    //       if (todayNotifications.isNotEmpty) ...[
                    //         const Padding(
                    //           padding: EdgeInsets.only(bottom: 8),
                    //           child: Text(
                    //             'Aujourd\'hui',
                    //             style: TextStyle(
                    //               color: Color(0xFF1A1A1A),
                    //               fontWeight: FontWeight.w600,
                    //               fontSize: 14,
                    //             ),
                    //           ),
                    //         ),
                    //         ...todayNotifications.map((n) => _NotificationItem(
                    //               title: n.title,
                    //               description: n.body,
                    //               date: n.timestamp,
                    //               showDot: false,
                    //               bgColor: const Color(0xFFE9F5F0),
                    //               iconBgColor: const Color(0xFFD6EDE3),
                    //               iconPath: '',
                    //             )),
                    //         const SizedBox(height: 16),
                    //       ],
                    //       if (earlierNotifications.isNotEmpty) ...[
                    //         const Padding(
                    //           padding: EdgeInsets.only(bottom: 8),
                    //           child: Text(
                    //             'Plus tôt',
                    //             style: TextStyle(
                    //               color: Color(0xFF1A1A1A),
                    //               fontWeight: FontWeight.w600,
                    //               fontSize: 14,
                    //             ),
                    //           ),
                    //         ),
                    //         ...earlierNotifications.map((n) => _NotificationItem(
                    //               title: n.title,
                    //               description: n.body,
                    //               date: n.timestamp,
                    //               showDot: false,
                    //               bgColor: const Color(0xFFE9F5F0),
                    //               iconBgColor: const Color(0xFFD6EDE3),
                    //               iconPath: '',
                    //             )),
                    //       ],
                    //     ],
                    //   ],
                    // ),
                  ),
                ],
              ),
      ),
    );
  }
  

}
const sectionTitleStyle = TextStyle(
  color: Color(0xFF1A1A1A),
  fontWeight: FontWeight.w600,
  fontSize: 14,
);

class _NotificationItem extends StatelessWidget {
  final String title;
  final String description;
  final DateTime date;
  final bool showDot;
  final Color bgColor;
  final Color iconBgColor;
  final String iconPath;

  const _NotificationItem({
    required this.title,
    required this.description,
    required this.date,
    required this.showDot,
    required this.bgColor,
    required this.iconBgColor,
    required this.iconPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Center(
              child: Icon(Icons.notifications, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Color(0xFF6B7280),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('MMM d, yyyy – h:mm a').format(date),
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF9CA3AF),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

extension NotificationScheduleConverter on aw.NotificationSchedule {
  DateTime toScheduledDateTime() {
    if (this is aw.NotificationCalendar) {
      final calendar = this as aw.NotificationCalendar;
      return DateTime(
        calendar.year ?? DateTime.now().year,
        calendar.month ?? DateTime.now().month,
        calendar.day ?? DateTime.now().day,
        calendar.hour ?? 0,
        calendar.minute ?? 0,
        calendar.second ?? 0,
      );
    }
    // Fallback for other types like NotificationInterval
    return DateTime.now();
  }
}



// import 'package:flutter/material.dart';
// import 'package:flutter_app/screens/menu/notification/NotificationStorage%20.dart';
// import 'package:flutter_app/screens/menu/notification/models/NotificationModel.dart';
// import 'package:intl/intl.dart';

// class NotificationsListScreen extends StatefulWidget {
//   const NotificationsListScreen({Key? key}) : super(key: key);

//   @override
//   State<NotificationsListScreen> createState() => _NotificationsListScreenState();
// }

// class _NotificationsListScreenState extends State<NotificationsListScreen> {
//   List<NotificationModel> _notifications = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadNotifications();
//   }

//   Future<void> _loadNotifications() async {
//     final items = await NotificationStorage.getNotifications();
//     setState(() => _notifications = items);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final today = DateTime.now();
//     final todayNotifications = _notifications.where((n) =>
//       n.timestamp.year == today.year &&
//       n.timestamp.month == today.month &&
//       n.timestamp.day == today.day
//     ).toList();

//     final earlierNotifications = _notifications.where((n) =>
//       !(n.timestamp.year == today.year &&
//         n.timestamp.month == today.month &&
//         n.timestamp.day == today.day)
//     ).toList();

//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FB),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF8F9FB),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Color(0xFF4B4B4B)),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         title: const Text(
//           'Notifications',
//           style: TextStyle(
//             color: Color(0xFF1A1A1A),
//             fontWeight: FontWeight.w600,
//             fontSize: 18,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         child: _notifications.isEmpty
//             ? const Center(child: Text("No notifications yet."))
//             : Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFE3E5FF),
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: const Text(
//                           'All',
//                           style: TextStyle(
//                             color: Color(0xFF4F5BD5),
//                             fontWeight: FontWeight.w600,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       const Text(
//                         'Today',
//                         style: TextStyle(
//                           color: Color(0xFF6B7280),
//                           fontWeight: FontWeight.w400,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   Expanded(
//                     child: ListView(
//                       children: [
//                         if (todayNotifications.isNotEmpty) ...[
//                           const Padding(
//                             padding: EdgeInsets.only(bottom: 8),
//                             child: Text(
//                               'Aujourd\'hui',
//                               style: TextStyle(
//                                 color: Color(0xFF1A1A1A),
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ),
//                           ...todayNotifications.map((n) => _NotificationItem(
//                                 title: n.title,
//                                 description: n.body,
//                                 date: n.timestamp,
//                                 showDot: false,
//                                 bgColor: const Color(0xFFE9F5F0),
//                                 iconBgColor: const Color(0xFFD6EDE3),
//                                 iconPath: '',
//                               )),
//                           const SizedBox(height: 16),
//                         ],
//                         if (earlierNotifications.isNotEmpty) ...[
//                           const Padding(
//                             padding: EdgeInsets.only(bottom: 8),
//                             child: Text(
//                               'Plus tôt',
//                               style: TextStyle(
//                                 color: Color(0xFF1A1A1A),
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ),
//                           ...earlierNotifications.map((n) => _NotificationItem(
//                                 title: n.title,
//                                 description: n.body,
//                                 date: n.timestamp,
//                                 showDot: false,
//                                 bgColor: const Color(0xFFE9F5F0),
//                                 iconBgColor: const Color(0xFFD6EDE3),
//                                 iconPath: '',
//                               )),
//                         ],
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }

// class _NotificationItem extends StatelessWidget {
//   final String title;
//   final String description;
//   final DateTime date;
//   final bool showDot;
//   final Color bgColor;
//   final Color iconBgColor;
//   final String iconPath;

//   const _NotificationItem({
//     required this.title,
//     required this.description,
//     required this.date,
//     required this.showDot,
//     required this.bgColor,
//     required this.iconBgColor,
//     required this.iconPath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               color: iconBgColor,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: const Center(
//               child: Icon(Icons.notifications, size: 20),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 12,
//                     color: Color(0xFF1A1A1A),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   description,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 12,
//                     color: Color(0xFF6B7280),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   DateFormat('MMM d, yyyy – h:mm a').format(date),
//                   style: const TextStyle(
//                     fontSize: 11,
//                     color: Color(0xFF9CA3AF),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }







// import 'package:flutter/material.dart';
// import 'package:flutter_app/screens/menu/notification/NotificationStorage%20.dart';
// import 'package:flutter_app/screens/menu/notification/models/NotificationModel.dart';
// import 'package:intl/intl.dart';

// class NotificationsListScreen extends StatefulWidget {
//   const NotificationsListScreen({Key? key}) : super(key: key);

//   @override
//   State<NotificationsListScreen> createState() => _NotificationsListScreenState();
// }

// class _NotificationsListScreenState extends State<NotificationsListScreen> {
//   List<NotificationModel> _notifications = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadNotifications();
//   }

//   Future<void> _loadNotifications() async {
//     final items = await NotificationStorage.getNotifications();
//     setState(() => _notifications = items);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FB),//Color(0xFFF5F5FA),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF8F9FB),//Color(0xFFF5F5FA),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Color(0xFF4B4B4B)),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         title: const Text(
//           'Notifications',
//           style: TextStyle(
//             color: Color(0xFF1A1A1A),
//             fontWeight: FontWeight.w600,
//             fontSize: 18,
//           ),
//         ),
//         centerTitle: true,
//         // actions: [
//         //   IconButton(
//         //     icon: const Icon(Icons.tune, color: Color(0xFF9CA3AF)),
//         //     onPressed: () {},
//         //   ),
//         // ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//         child: _notifications.isEmpty
//             ? const Center(child: Text("No notifications yet."))
//             : Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFE3E5FF),
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: const Text(
//                           'All',
//                           style: TextStyle(
//                             color: Color(0xFF4F5BD5),
//                             fontWeight: FontWeight.w600,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       const Text(
//                         'Today',
//                         style: TextStyle(
//                           color: Color(0xFF6B7280),
//                           fontWeight: FontWeight.w400,
//                           fontSize: 14,
//                         ),
//                       ),
//                     ],
//                   ),
//                   // const SizedBox(height: 16),
//                   // const Text(
//                   //   'New',
//                   //   style: TextStyle(
//                   //     color: Color(0xFF1A1A1A),
//                   //     fontWeight: FontWeight.w600,
//                   //     fontSize: 14,
//                   //   ),
//                   // ),
//                   const SizedBox(height: 12),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: _notifications.length,
//                       itemBuilder: (context, index) {
//                         final n = _notifications[index];
//                         return _NotificationItem(
//                           title: n.title,
//                           description: n.body,
//                           date: n.timestamp,
//                           showDot: index % 2 == 0, // Dummy unread marker
//                           bgColor: const Color(0xFFE9F5F0),
//                           iconBgColor: const Color(0xFFD6EDE3),
//                           iconPath: 'https://placehold.co/20x20/png?text=%F0%9F%9A%80',
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }
// }

// class _NotificationItem extends StatelessWidget {
//   final String title;
//   final String description;
//   final DateTime date;
//   final bool showDot;
//   final Color bgColor;
//   final Color iconBgColor;
//   final String iconPath;

//   const _NotificationItem({
//     required this.title,
//     required this.description,
//     required this.date,
//     required this.showDot,
//     required this.bgColor,
//     required this.iconBgColor,
//     required this.iconPath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 40,
//             height: 40,
//             decoration: BoxDecoration(
//               color: iconBgColor,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Center(
//               child: Icon(Icons.notifications, size: 20),
//               // Image.network(
//               //   iconPath,
//               //   width: 20,
//               //   height: 20,
//               //   errorBuilder: (context, error, stackTrace) =>
//               //       const Icon(Icons.notifications, size: 20),
//               // ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w600,
//                     fontSize: 12,
//                     color: Color(0xFF1A1A1A),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   description,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w400,
//                     fontSize: 12,
//                     color: Color(0xFF6B7280),
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   DateFormat('MMM d, yyyy – h:mm a').format(date),
//                   style: const TextStyle(
//                     fontSize: 11,
//                     color: Color(0xFF9CA3AF),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // if (showDot)
//           //   Container(
//           //     width: 10,
//           //     height: 10,
//           //     margin: const EdgeInsets.only(left: 8),
//           //     decoration: const BoxDecoration(
//           //       color: Color(0xFF2B3B9F),
//           //       shape: BoxShape.circle,
//           //     ),
//           //   ),
//         ],
//       ),
//     );
//   }
// }
