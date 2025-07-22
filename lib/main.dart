// import 'package:flutter/material.dart';
// import 'package:prospectra/screens/menu/notification/FlutterLocalNotifications.dart';
// import 'screens/splash.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:timezone/data/latest_all.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;

// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// void main() async {
 
//   WidgetsFlutterBinding.ensureInitialized();
//   tz.initializeTimeZones();

//   const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
//   const initSettings = InitializationSettings(android: androidInit);

//   await flutterLocalNotificationsPlugin.initialize(initSettings);
// debugPrint('App starting at ${DateTime.now()}');
//   runApp(MyApp());
// }


// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       //  theme: ThemeData.light(), // ← hardcoded
//   darkTheme: ThemeData.dark(),
//   themeMode: ThemeMode.light, // ← force light mode for testing
//       title: 'Flutter App',
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         fontFamily: 'Inter', // Using Inter font as specified in the design
//       ),
//       home: const Splash(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:prospectra/screens/authentication/handlers/api_handler.dart';
import 'package:prospectra/screens/authentication/login.dart';
import 'package:prospectra/screens/home.dart';
import 'package:prospectra/screens/menu/contacts/pages/home_page.dart';
import 'package:prospectra/screens/menu/dashboard.dart';
import 'package:prospectra/screens/menu/more/more.dart';
import 'package:prospectra/screens/menu/notification/FlutterLocalNotifications.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:prospectra/screens/menu/offres.dart';
import 'package:prospectra/screens/menu/speedTest/speedTest.dart';
import 'package:prospectra/screens/splash.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:get/get.dart';
import 'package:prospectra/screens/menu/mail/mail.dart';
import 'package:go_router/go_router.dart';


final _rootNavigatorKey = GlobalKey<NavigatorState>();
final apiHandler = ApiHandler();
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  navigatorKey: _rootNavigatorKey,
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) async {
      final isLoggedIn = await apiHandler.isLoggedIn();
        return isLoggedIn ? '/home' : '/splash';
      },
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => HomePage(),
    ),
    GoRoute(
      path: '/splash',
      builder: (context, state) => const Splash(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const Login(),
    ),
    // ... other routes
    GoRoute(
      path: '/mail',
      builder: (context, state) {
        final email = state.extra as String; // passed via context.push
        return ComposeEmailScreen(email: email);
      },
      // Optional: no transition
      pageBuilder: (context, state) {
        final email = state.extra as String;
        return CustomTransitionPage(
          key: state.pageKey,
          child: ComposeEmailScreen(email: email),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return child; // no transition
          },
        );
      },
    ),
//     GoRoute(
//   path: '/check-speed',
//   parentNavigatorKey: _rootNavigatorKey, // 👈 important for dialog-only routes
//   pageBuilder: (context, state) {
//     return const MaterialPage(
//       fullscreenDialog: true,
//       child: SpeedDialogLauncher(),
//     );
//   },
// ),

  ],
);

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) {
        return TestDashboardPage();
      },
    ),
    GoRoute(
      path: '/contacts',
      builder: (context, state) {
        return MyHomePage();
      },
    ),
    GoRoute(
      path: '/offres',
      builder: (context, state) {
        return DashboardPage();
      },
    ),
    GoRoute(
      path: '/support',
      builder: (context, state) {
        return Center(child: Text('Support'));
      },
    ),
    GoRoute(
      path: '/more',
      builder: (context, state) {
        return MoreScreen();
      },
    ),
  ],
);
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();
late Widget composeScreen;

void main() async {
  // WidgetsFlutterBinding.ensureInitialized();
  // tz.initializeTimeZones();

  // const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
  // const initSettings = InitializationSettings(android: androidInit);
  // await flutterLocalNotificationsPlugin.initialize(initSettings);
WidgetsFlutterBinding.ensureInitialized();

  AwesomeNotifications().initialize(
    null,
    [
      NotificationChannel(
        channelKey: 'calendar_channel',
        channelName: 'Calendar Notifications',
        channelDescription: 'Reminders for calendar events',
        defaultColor: Colors.blue,
        ledColor: Colors.white,
        importance: NotificationImportance.High,
      ),
    ],
  );

  // final apiHandler = ApiHandler();
  final isLoggedIn = await apiHandler.isLoggedIn();

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(//GetMaterialApp(
      title: 'Prospectra',
      routerConfig: appRouter,
      
      debugShowCheckedModeBanner: false,
       theme: ThemeData(
        primarySwatch: Colors.green,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.light,
      // home: isLoggedIn ? HomePage() : const Splash(), // 👈 Choose screen based on login
    );
  }
}








// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Initialize time zone
//   tz.initializeTimeZones();
//   tz.setLocalLocation(tz.getLocation('Europe/Paris')); // Change to your local timezone

//   // Initialization settings
//   const AndroidInitializationSettings androidSettings =
//       AndroidInitializationSettings('@mipmap/ic_launcher');

//   const InitializationSettings initSettings = InitializationSettings(
//     android: androidSettings,
//   );

//   await flutterLocalNotificationsPlugin.initialize(initSettings);

//   runApp(MyApp());
// }
// Future<void> scheduleEventNotification({
//   required int id,
//   required String title,
//   required String body,
//   required DateTime scheduledDateTime,
// }) async {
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
//   // androidScheduleMode: ScheduleMode.exactAllowWhileIdle,
//   androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
// );

// }



 // WidgetsFlutterBinding.ensureInitialized();
  // tz.initializeTimeZones(); // Add this
  
  // final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  //     FlutterLocalNotificationsPlugin();

  // const AndroidInitializationSettings initializationSettingsAndroid =
  //     AndroidInitializationSettings('@mipmap/ic_launcher');

  // const InitializationSettings initializationSettings = InitializationSettings(
  //   android: initializationSettingsAndroid,
  // );

  // await flutterLocalNotificationsPlugin.initialize(initializationSettings);