import 'dart:async';
import 'dart:io';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/checkin-out/avancement.dart';
import 'package:prospectra/screens/menu/map/nearestLeads.dart';
import 'package:prospectra/screens/menu/notification/notification.dart';
import 'package:prospectra/screens/menu/scanIDcard/addContactDialog.dart';
import 'menu/more/more.dart';
import './menu/contacts/pages/home_page.dart';
import 'menu/dashboard.dart';
import 'forms/AddProspect.dart';
import 'forms/AddClient.dart';
import 'menu/portfeuille/pages/portfeuille.dart';
import 'menu/offres.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:hawk_fab_menu/hawk_fab_menu.dart';
import 'package:flutter_snake_navigationbar/flutter_snake_navigationbar.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:http/http.dart' as http;
import 'package:giffy_dialog/giffy_dialog.dart' as giffy;
import 'package:lottie/lottie.dart';
import './menu/importContact.dart' as importContact;
import 'menu/calendar/calendar.dart';

final List<Company> companies = [
  Company(
    id: 1,
    name: "Centre Commercial Bab Ezzouar",
    latitude: 36.71244858106138,
    longitude: 3.196139710612281, 
  ),
  Company(
    id: 2,
    name: "Société Générale Algérie - Agence Bab Ezzouar", 
    latitude: 36.71541040338794,
    longitude: 3.1892510028495984,
  ),
  Company(
    id: 3,
    name: "Algérie Télécom - Bab Ezzouar", 
    latitude: 36.721450658604596,
    longitude: 3.2000063268097745,
  ),
  Company(
    id: 4,
    name: "Sarl Icosnet",
    latitude: 36.75980994899583,
    longitude: 2.9638639375981475,
  ),
  Company(
    id: 5,
    name: "Banque Nationale d’Algérie (BNA) - Bab Ezzouar", 
    latitude: 36.71576840417727,
    longitude: 3.199702548884789,
  ),
  Company(
    id: 6,
    name: "KPMG Algérie",
    latitude: 36.70980861073531,
    longitude: 3.192250093414618,
  ),
  Company(
    id: 7,
    name: "Mobilis Agence Bab Ezzouar",
    latitude: 36.713214068553214,
    longitude: 3.196530827600014,
  ),
  Company(
    id: 8,
    name: "Hotel Ibis Alger Aéroport",
    latitude: 36.715337213393326,
    longitude: 3.197860872159271,
  ),
  Company(
    id: 9,
    name: "Condor Electronics",
    latitude: 36.712852716935814,
    longitude: 3.201893770292393,
  ),
  Company(
    id: 10,
    name: "Trust Bank Algeria",
    latitude: 36.74439329996124,
    longitude: 3.2862873391208747,
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
   HawkFabMenuController hawkFabMenuController = HawkFabMenuController();
    LottieComposition? _preloadedLottie;

   
@override
  void initState() {
    super.initState();
    _preloadLottie();
    AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
  if (!isAllowed) {
    AwesomeNotifications().requestPermissionToSendNotifications();
  }
});
  }

Future<void> _preloadLottie() async {
    final asset = AssetLottie('assets/animations/rocket2.json');
    final composition = await asset.load(); // <-- This loads it into memory
    setState(() {
      _preloadedLottie = composition;
    });
  }


  // Define the different menu items for each page
  List<HawkFabMenuItem> get _currentMenuItems {
    switch (_selectedIndex) {
      case 0:
        return [
           HawkFabMenuItem(
            label: 'Speed Test',
            ontap: () {
            
               checkNetworkSpeed(context);
             
            },
            icon: const Icon(Icons.speed_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
           
          ),
          HawkFabMenuItem(
            label: 'Calendrier',
            ontap: () async {
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => CalendarHomePage(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));

            },
            icon: const Icon(Icons.calendar_month_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
            // labelColor: Colors.blue,
          ),
          HawkFabMenuItem(
            label: 'Avancement Check-in',
            ontap: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Avancement Check-in selectionné')),
              );
              showAvancementDialog(context);
            
            },
            icon: const Icon(Icons.map_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
          ),
           HawkFabMenuItem(
            label: 'Prospects les plus proches',
            ontap: () async {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Prospects les plus proches selectionné')),
              );
              
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => CompanyMapScreen(companies: companies,),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
            },
            icon: const Icon(Icons.map_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
          ),
        ];
      case 1:
        return [
          HawkFabMenuItem(
            label: 'Mon Portefeuille',
            ontap: () async{
              
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => EntrepriseListPage(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));

            },
            
            icon: const Icon(Icons.wallet_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
          
          ),
           HawkFabMenuItem(
            label: 'Ajouter un prospect',
            ontap: () async{
              
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => PersonalInfoStep(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));

            
              //  Navigator.push(context,  MaterialPageRoute(builder: (context) => PersonalInfoStep()),);
            },
            icon: const Icon(Icons.contacts_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
            // labelColor: Colors.blue,
          ),
          HawkFabMenuItem(
            label: 'Ajouter un client',
            ontap: () async{
              
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => VerticalStepperWithDropdown(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
            },
            icon: const Icon(Icons.import_contacts_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
           
          ),
          HawkFabMenuItem(
            label: 'Ajouter un contact',
            ontap: () async{
              showAddContactDialog(context);
},
            icon: const Icon(Icons.map_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
          ),
          HawkFabMenuItem(
            label: 'Importer des contacts',
            ontap: () async{
              
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => importContact.ContactsPage(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Importation des contacts selectionné')),
              );
             
            },
            icon: const Icon(Icons.import_contacts_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
         
          ),
        ];
      case 2:
        return [
           HawkFabMenuItem(
            label: 'Speed Test',
            ontap: () {
             
               checkNetworkSpeed(context);
             
            },
            icon: const Icon(Icons.speed_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
            // labelColor: Colors.blue,
          ),
          HawkFabMenuItem(
            label: 'Importer des contacts',
           ontap: () async{
              
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => importContact.ContactsPage(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Importation des contacts selectionné')),
              );
             
            },
            icon: const Icon(Icons.import_contacts_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
           
          ),
          HawkFabMenuItem(
            label: 'Prospects les plus proches',
            ontap: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Prospects les plus proches selectionné')),
              );
            },
            icon: const Icon(Icons.map_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
          ),
        ];
        case 3:
        return [
           HawkFabMenuItem(
            label: 'Speed Test',
            ontap: () {
              
               checkNetworkSpeed(context);
              
            },
            icon: const Icon(Icons.speed_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
            // labelColor: Colors.blue,
          ),
          HawkFabMenuItem(
            label: 'Importer des contacts',
            ontap: () async{
              
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => importContact.ContactsPage(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Importation des contacts selectionné')),
              );
             
            },
            icon: const Icon(Icons.import_contacts_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
           
          ),
          HawkFabMenuItem(
            label: 'Prospects les plus proches',
            ontap: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Prospects les plus proches selectionné')),
              );
            },
            icon: const Icon(Icons.map_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
          ),
        ];
        case 4:
        return [
           HawkFabMenuItem(
            label: 'Speed Test',
            ontap: () {
              
               checkNetworkSpeed(context);
            
            },
            icon: const Icon(Icons.speed_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
            // labelColor: Colors.blue,
          ),
          HawkFabMenuItem(
            label: 'Importer des contacts',
           ontap: () async{
              
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => importContact.ContactsPage(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Importation des contacts selectionné')),
              );
              
            },
            icon: const Icon(Icons.import_contacts_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
            // labelColor: Colors.white,
            // labelBackgroundColor: Colors.blue,
          ),
          HawkFabMenuItem(
            label: 'Prospects les plus proches',
            ontap: () {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Prospects les plus proches selectionné')),
              );
            },
            icon: const Icon(Icons.map_outlined, color: Colors.white,),
            color: Color(0xFF3FAE2A),
          ),
        ];
      default:
        return [];
    }
  }



  final List<Widget> _pages = [
    TestDashboardPage(),
    MyHomePage(),
    DashboardPage(),
    Center(child: Text('Support')),
    MoreScreen(),
  ];




  ShapeBorder? bottomBarShape = const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(25)),
  );
  SnakeBarBehaviour snakeBarStyle = SnakeBarBehaviour.floating;
  EdgeInsets padding = const EdgeInsets.all(12);

  SnakeShape snakeShape = SnakeShape.circle;

int _selectedIndex = 0;




  // Function to check network speed(Future Method)
 Future<void> checkNetworkSpeed(BuildContext context) async {
  final url = 'https://drive.google.com/uc?export=download&id=1lEn1DtJQW6-nTcoS_FG7-EB3Kamy0147';


  final stopwatch = Stopwatch()..start();

  // Show loading dialog before starting the download
  showDialog(
    context: context,
    barrierDismissible: false,  // Prevent closing the dialog by tapping outside
    
    builder: (BuildContext context) {
      return 
      giffy.GiffyDialog.lottie(
        shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
       Lottie.asset(
         "assets/animations/rocket2.json",
         height: 200,
         fit: BoxFit.scaleDown,
       ),
       backgroundColor: Colors.white,
       title: Text(
         'Checking Network Speed',
         textAlign: TextAlign.center,
       ),
       content: Row(
          children: [
            CircularProgressIndicator(color: Color(0xFF3FAE2A)), // Loading spinner
            SizedBox(width: 20),
            Text('Please wait...'), // Message while loading
          ],
        ),
       actions: [
         TextButton(
           onPressed: () => Navigator.pop(context, 'OK'),
           child: const Text('OK', style: TextStyle(color: Color(0xFF3FAE2A))),
         ),
       ],
     );
    },
  );

  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final elapsed = stopwatch.elapsedMilliseconds;

      // Calculate download speed in Kbps
      final speedInKbps = ((response.bodyBytes.length / 1024) / (elapsed / 1000)) * 8;

      // Dismiss the loading dialog and show the result dialog
      Navigator.of(context).pop(); // Close the loading dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return giffy.GiffyDialog.lottie(
            shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
       Lottie.asset(
         "assets/animations/rocket2.json",
         height: 200,
         fit: BoxFit.scaleDown,
       ),
            backgroundColor: Colors.white,
            title: Text('Network Speed',textAlign: TextAlign.center,),
            content: Text(
              'Download speed: ${speedInKbps.toStringAsFixed(2)} Kbps',
            ),
            actions:[
              TextButton(
           onPressed: () => Navigator.pop(context, 'OK'),
           child: const Text('OK', style: TextStyle(color: Color(0xFF3FAE2A))),
         ),
            ],
          );
        },
      );
    } else {
      Navigator.of(context).pop(); // Close the loading dialog
      // Show an error dialog if the download failed
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return giffy.GiffyDialog.lottie(
            shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
       Lottie.asset(
         "assets/animations/rocket2.json",
         height: 200,
         fit: BoxFit.scaleDown,
       ),
            backgroundColor: Colors.white,
            title: Text('Error',textAlign: TextAlign.center,),
            content: Text(
              'Failed to download the file. Status code: ${response.statusCode}',
            ),
            actions: [
              TextButton(
           onPressed: () => Navigator.pop(context, 'OK'),
           child: const Text('OK', style: TextStyle(color: Color(0xFF3FAE2A))),
         ),
            ],
          );
        },
      );
    }
  } catch (e) {
    Navigator.of(context).pop(); // Close the loading dialog
    // Show an error dialog in case of an exception
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return giffy.GiffyDialog.lottie(
          shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
       Lottie.asset(
         "assets/animations/rocket2.json",
         height: 200,
         fit: BoxFit.scaleDown,
       ),
          backgroundColor: Colors.white,
          title: Text('Error',textAlign: TextAlign.center,),
          content: Text('Error: Network is unreachable !'),
          actions: [
            TextButton(
           onPressed: () => Navigator.pop(context, 'OK'),
           child: const Text('OK', style: TextStyle(color: Color(0xFF3FAE2A))),
         ),
          ],
        );
      },
    );
  }
}

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return WillPopScope(
      onWillPop: () async {
        // Exit the app
        if (Platform.isAndroid) {
          SystemNavigator.pop(); // preferred over exit(0)
        } else {
          exit(0); // iOS doesn't allow programmatic exit, but just in case
        }
        return false; // prevent default back behavior
      },
      child:
    Scaffold(
      appBar: PreferredSize(
    preferredSize: Size.fromHeight(kToolbarHeight),
    child: Material(
      elevation: 6,
      shadowColor: Colors.black.withOpacity(0.3),
      child:AppBar(
        automaticallyImplyLeading: false,
        elevation: 0, // default is 4; increase for stronger shadow
        backgroundColor: Colors.white,//Color.fromARGB(255, 246, 245, 245),//Colors.white,//Color(0xFF3FAE2A),//Colors.green[700]
         title: Row(
    children:[
      Padding(
    padding: const EdgeInsets.fromLTRB(2,2,5,2),
          child:Image.asset('assets/images/logo.png', width:MediaQuery.of(context).size.width * 0.09,),
      ),
      SizedBox(width: MediaQuery.of(context).size.width * 0.03,),
          Text("Bonjour Mme. Asma!",style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 15,
                   
                  ),) ,
                  ]),
       
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero, // This removes the rounded corners, making it 90° angles
          ),
         
      actions: [
          IconButton(
      icon: Icon(Icons.notifications, color: Color(0xFF3FAE2A),  size: MediaQuery.of(context).size.width * 0.08,),
      onPressed: () async {
    showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
  await Future.delayed(const Duration(milliseconds: 100));
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => NotificationsListScreen(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
      },
    ),
      ],
      ),
    ),
      ),
      body:HawkFabMenu(
        icon: AnimatedIcons.menu_close,
        fabColor: Color(0xFF3FAE2A),
        iconColor: Colors.white,
        hawkFabMenuController: hawkFabMenuController,
        items:_currentMenuItems,
        body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      ),
     
 bottomNavigationBar: Material(
        color: Colors.white,
        elevation: 6, // 👈 Shadow elevation here
        shadowColor: Colors.black.withOpacity(0.3),
        child: SnakeNavigationBar.color(
        shadowColor: Colors.black.withOpacity(0.3),
        behaviour: SnakeBarBehaviour.pinned, // stays at bottom
        snakeShape: SnakeShape.indicator, // only a line, not full circle
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(0),
            topRight: Radius.circular(0),
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
       
        snakeViewColor: Color(0xFF3FAE2A), // the moving bar color
        selectedItemColor: Color(0xFF3FAE2A),
        unselectedItemColor: Colors.grey.shade900,
        height: screenSize.height*0.1,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(FluentIcons.home_48_regular, ), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(FluentIcons.book_contacts_32_regular, ), label: 'Contacts'),
          BottomNavigationBarItem(icon: Icon(FluentIcons.gift_24_regular, ), label: 'Offres'),
          BottomNavigationBarItem(icon: Icon(FluentIcons.person_support_32_regular, ), label: 'Support'),
          BottomNavigationBarItem(icon: Icon(FluentIcons.more_horizontal_48_regular, ), label: 'Plus'),
        ],
      ),
 ),

    ),
    );
  }

}

