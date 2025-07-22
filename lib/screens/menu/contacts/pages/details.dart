import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/portfeuille/pages/details_new.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:phone_state/phone_state.dart';
import '../models/contact.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../portfeuille/models/entreprise.dart';
import '../../../forms/EditContact.dart';
import 'dart:math';
import '../../mail/mail.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';


class ContactDetailsPage extends StatefulWidget {
  final Contact contact;
  const ContactDetailsPage({Key? key, required this.contact}) : super(key: key);

  @override
  _ContactDetailsPageState createState() => _ContactDetailsPageState();
}

class _ContactDetailsPageState extends State<ContactDetailsPage> {
  // final Contact contact;

  // ContactDetailsPage({Key? key, required this.contact}) : super(key: key);

Future<void> _sendSMS(BuildContext context,String phoneNumber) async {
  final Uri smsUri = Uri(scheme: 'sms', path: phoneNumber);
  if (await launchUrl(smsUri)) {
    // await launchUrl(smsUri);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Got it')),
              );
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('erreur')),
              );
  }
}

PhoneStateStatus _lastStatus = PhoneStateStatus.NOTHING;

Future<void> _call(BuildContext context, String phoneNumber) async {
  // Request phone permission
  final status = await Permission.phone.request();
  if (!status.isGranted) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Permission denied')),
    );
    return;
  }

  // Start listening for phone state changes
  PhoneState.stream.listen((PhoneState event) {
    final currentStatus = event.status;
    if (_lastStatus != currentStatus) {
      _lastStatus = currentStatus;

      if (currentStatus == PhoneStateStatus.CALL_ENDED) {
      showDialog(
        barrierDismissible:false,
  context: context,
  builder: (context) {
    String? resultat;
    String? motif;
    List<String> selectedOffres = [];

    final List<String> allOffres = ['Offre A', 'Offre B', 'Offre C'];

    return StatefulBuilder(
      builder: (context, setState) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Colors.green,
            onPrimary: Colors.white,
            surface: Colors.white,
            onSurface: Colors.black,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(foregroundColor: Colors.green),
          ),
        ),
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(8)),
          ),
          title: Text('Call Ended'),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
  padding: const EdgeInsets.only(bottom: 10),
  child: 
                DropdownButtonFormField2<String>(
                  value: resultat,
                  decoration: InputDecoration(labelText: "Résultat de l'appel"),
                  items: [
                    DropdownMenuItem(value: 'intéressé', child: Text('Intéressé')),
                    DropdownMenuItem(value: 'non intéressé', child: Text('Non intéressé')),
                  ],
                  onChanged: (value) {
                    setState(() {
                      resultat = value;
                      motif = null;
                      selectedOffres.clear();
                    });
                  },
                ),
                ),
                const SizedBox(height: 16),

                if (resultat == 'non intéressé')
                  DropdownButtonFormField2<String>(
                    value: motif,
                    decoration: InputDecoration(labelText: "Motif"),
                    items: [
                      DropdownMenuItem(value: 'trop cher', child: Text('Trop cher')),
                      DropdownMenuItem(value: 'pas besoin', child: Text('Pas besoin')),
                      DropdownMenuItem(value: 'autre', child: Text('Autre')),
                    ],
                    onChanged: (value) => setState(() => motif = value),
                  ),

                if (resultat == 'intéressé')
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Offres intéressantes',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      ...allOffres.map((offre) => CheckboxListTile(
                            title: Text(offre),
                            value: selectedOffres.contains(offre),
                            onChanged: (checked) {
                              setState(() {
                                if (checked == true) {
                                  selectedOffres.add(offre);
                                } else {
                                  selectedOffres.remove(offre);
                                }
                              });
                            },
                          )),
                    ],
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                print('Résultat: $resultat');
                print('Motif: $motif');
                print('Offres: $selectedOffres');
                Navigator.pop(context);
              },
              child: Text('Valider'),
            ),
          ],
        ),
      ),
    );
  },
);
      }
    }
  });

  // Launch phone dialer
  final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
  if (await launchUrl(phoneUri)) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Got it')),
    );
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Erreur')),
    );
  }
}
Future<void> _openGoogleMeet(BuildContext context,) async {
  final Uri meetUri = Uri.parse('https://meet.google.com');

  if (await launchUrl(meetUri, mode: LaunchMode.externalApplication)) {
    // await launchUrl(meetUri, mode: LaunchMode.externalApplication);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Got it')),
              );
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('erreur')),
              );
  }
}
Future<void> openWebsite(BuildContext context,String url) async {
  if (!url.startsWith('http')) {
    url = 'https://$url';
  }

  final Uri websiteUri = Uri.parse(url);

  if (await launchUrl(websiteUri, mode: LaunchMode.externalApplication)) {
    // await launchUrl(websiteUri, mode: LaunchMode.externalApplication);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Got it')),
              );
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('erreur')),
              );
  }
}  
late final Widget composeScreen;

@override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    precacheImage(const AssetImage('assets/images/logo.png'), context);
    ComposeEmailScreen(email: widget.contact.email);
  composeScreen = ComposeEmailScreen(email: widget.contact.email);
  });
}
 void _navigateToMail(BuildContext context) async {
    // Optional quick loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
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

    await Future.delayed(const Duration(milliseconds: 300));

    if (context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => composeScreen,
          transitionsBuilder: (_, animation, __, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    final String name = "${widget.contact.name} ${widget.contact.surname}";
  final Map<String, String> phoneNumbers = 
    {'number': '${widget.contact.phone}', 'label': 'Mobile'};

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FB),
      appBar: AppBar(
        title: Text(""),
        actions: [
          IconButton(icon: Icon(Icons.edit), onPressed: () {Navigator.push(context,  MaterialPageRoute(builder: (context) => ModifContact()),);}),
          IconButton(icon: Icon(Icons.comment_outlined), onPressed: () {}),
          IconButton(icon: Icon(Icons.delete), onPressed: () {
            showDialog(
  context: context,
  builder: (context) => Theme(
    data: Theme.of(context).copyWith(
      colorScheme: const ColorScheme.light(
        primary: Colors.green,     // For text selection, etc.
        onPrimary: Colors.white,   // Text on primary color
        surface: Colors.white,     // Background of dialog
        onSurface: Colors.black,   // Default text
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.green, // "Cancel" button
        ),
      ),
    ),
    child: AlertDialog(
      shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
      title: const Text('Delete Contact?'),
      content: const Text('Are you sure you want to delete this contact?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Delete', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  ),
);
          }),
        ],
        backgroundColor: Color(0xFFF8F9FB),
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(height: 30,),
          Initicon(
                text: name,
                size: 100,
                style: TextStyle(fontSize: 30,),
                backgroundColor: Colors.green,
              ),
          SizedBox(height: 25),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          child:Text(name, style: TextStyle(fontSize: 18), textAlign: TextAlign.center),
          ),
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildAction(Icons.call, "Appel",
              onTap:() {_call(context,widget.contact.phone);}),
              _buildAction(Icons.email, "Email",
              onTap: () {
  //              showDialog(
  //   context: context,
  //   barrierDismissible: false, // Prevent tapping out
  //   builder: (context) => const Center(
  //     child: SizedBox(
  //       height: 50,
  //       width: 50,
  //       child: CircularProgressIndicator(
  //         strokeWidth: 4,
  //         valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
  //       ),
  //     ),
  //   ),
  // );

  // try {
  //   // Simulate minimal wait or preload data
  //   await Future.delayed(const Duration(seconds: 1));
  // } finally {
  //   // Navigator.of(context, rootNavigator: true).pop();
  //   Get.back();
  // }
// _navigateToMail(context);
context.push('/mail', extra: widget.contact.email);

  // Get.to(
  //   () => composeScreen,
  //   transition: Transition.noTransition,
  //   // transition: Transition.fadeIn,
  //   // duration: const Duration(milliseconds: 200),
  // );
  // Navigator.of(context).push(
  //       PageRouteBuilder(
  //         pageBuilder: (_, __, ___) => composeScreen,
  //         // transitionsBuilder: (_, animation, __, child) =>
  //         //     FadeTransition(opacity: animation, child: child),
  //       ),
  //     );
//                    showDialog(
//       context: context,
//       barrierDismissible: true, // prevent closing while loading
//      builder: (context) => const Center(
//   child: SizedBox(
//     height: 50,
//     width: 50,
//     child: CircularProgressIndicator(
//       strokeWidth: 4,
//       valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
//     ),
//   ),
// ),

//     );

//    try {
//       // Simulate loading or fetch your actual data here
//       await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
//     } finally {
//       // Ensure the loading dialog closes
//       Navigator.of(context, rootNavigator: true).pop();
//     }
// Get.to(() => ComposeEmailScreen(email: widget.contact.email),transition: Transition.cupertino,
//     duration: Duration(milliseconds: 150),);
    // Use pushReplacement if you don't want to return back, or push if you do
    // Navigator.of(context).pop(); // Close the dialog
    //  await Future.delayed(Duration.zero, () {
    //        Get.to(() => ComposeEmailScreen(email: widget.contact.email),transition: Transition.cupertino,
    // duration: Duration(milliseconds: 150),);});
//   await Future.delayed(const Duration(milliseconds: 100));
//    Navigator.of(context).push(PageRouteBuilder(
//   pageBuilder: (_, __, ___) => ComposeEmailScreen(email: widget.contact.email),
//   transitionsBuilder: (_, animation, __, child) {
//     return FadeTransition(opacity: animation, child: child);
//   },
// ));
  // Future.delayed(Duration.zero, () {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(builder: (context) => ComposeEmailScreen(email: widget.contact.email)),
  //   );
  // });
}
              // onTap:(){
              //   Navigator.push(context,  MaterialPageRoute(builder: (context) => (ComposeEmailScreen(email:contact.email))),);
              //   }
              ),
              _buildAction(Icons.video_call, "Vidéo",
              onTap:(){_openGoogleMeet(context);}),
            ],
          ),
          SizedBox(height: 30),
          _buildSectionTitle("Coordonnées"),
          _buildPhone(context,phoneNumbers),
          SizedBox(height: 30),
          _buildSectionTitle("Détails du contact"),
          ListTile(
            leading: Icon(Icons.business_outlined),
            title: Text(widget.contact.company),
            trailing:  InkWell(
        onTap: (){
String type = (Random().nextBool()) ? 'client' : 'prospect';
      final List<String> possibleStatuses = [
  'intéressé',
  'non intéressé',
  'à relancer',
];
final List<String> possibleMotifs = [
  'trop cher',
  'pas pour le moment',
  'problème service',
  'réseau instable',
];

String motif = possibleMotifs[Random().nextInt(possibleMotifs.length)];

String status = possibleStatuses[Random().nextInt(possibleStatuses.length)];
Entreprise entreprise = Entreprise(
      name: widget.contact.company,
      contact: widget.contact,
      phone: widget.contact.phone,
      email: widget.contact.email,
      address: widget.contact.address,
      city: widget.contact.city,
      state: type,
      status:status,
      motif:motif
    );

           Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EntrepriseDetailsPage2(entreprise: entreprise,),
      ),
    );
          }, // Only clickable if enabled
        child :Icon(Icons.info_outline),),
        // ),
    
          ),
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, String label, {bool enabled = true, VoidCallback? onTap}) {
    return GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: 
    Column(
      children: [
        InkWell(
        onTap: enabled ? onTap : null, // Only clickable if enabled
        child : CircleAvatar(
          radius: 25,
          backgroundColor: enabled ? Colors.blue[50] : Colors.grey[300],
          child: Icon(icon, color: enabled ? Colors.black87 : Colors.grey),
        ),
        ),
        SizedBox(height: 5),
        Text(label),
      ],
    ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      child: Text(title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  Widget _buildPhone(BuildContext context,Map<String, String> numbers) {
    return
          ListTile(
          leading: Icon(Icons.phone),
          title: Text(numbers['number']!),
          subtitle: Text(numbers['label']!),
          trailing:  InkWell(
        onTap: (){_sendSMS(context, numbers['number']!);}, // Only clickable if enabled
        child :Icon(Icons.message),),
    );
  }
}


// Future<void> _call(BuildContext context,String phoneNumber)  async {
//   final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
//   if (await launchUrl(phoneUri)) {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Got it')),
//               );
//   } else {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('erreur')),
//               );
//   }
// }


  //       showDialog(
  //         context: context,
  // builder: (context) => Theme(
  //   data: Theme.of(context).copyWith(
  //     colorScheme: const ColorScheme.light(
  //       primary: Colors.green,     // For text selection, etc.
  //       onPrimary: Colors.white,   // Text on primary color
  //       surface: Colors.white,     // Background of dialog
  //       onSurface: Colors.black,   // Default text
  //     ),
  //     textButtonTheme: TextButtonThemeData(
  //       style: TextButton.styleFrom(
  //         foregroundColor: Colors.green, // "Cancel" button
  //       ),
  //     ),
  //   ),
  //   child: AlertDialog(
  //     shape: RoundedRectangleBorder(
  //    borderRadius: BorderRadius.all(
  //       Radius.circular(8),
  //    ),
  //  ),
  //           title: Text('Call Ended'),
  //           content: Text('The phone call has ended.'),
  //           actions: [
  //             TextButton(
  //               onPressed: () => Navigator.pop(context),
  //               child: Text('OK'),
  //             ),
  //           ],
  //         ),
  // ),
  //       );

   // CircleAvatar(
          //   radius: 50,
          //   backgroundColor: Colors.green,
          //   child: Text(
          //     name[0],
          //     style: TextStyle(fontSize: 50, color: Colors.white),
          //   ),
          // ),