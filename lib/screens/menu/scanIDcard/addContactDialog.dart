import 'package:flutter/material.dart';
import 'package:prospectra/screens/forms/AddContact.dart';
import 'package:prospectra/screens/menu/scanIDcard/id_scan.dart';
import 'package:giffy_dialog/giffy_dialog.dart';
import 'package:prospectra/screens/menu/scanIDcard/scanID.dart';
import 'package:prospectra/screens/menu/scanIDcard/live_mrz_scanner.dart';

void showAddContactDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,  // Prevent closing the dialog by tapping outside
    
    builder: (BuildContext context) {
      return 
      GiffyDialog.lottie(
        shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
       Lottie.asset(
         "assets/animations/addContact.json",
         height: 200,
         fit: BoxFit.scaleDown,
       ),
       backgroundColor: Colors.white,
       title: Text(
         'Ajouter un contact',
         textAlign: TextAlign.center,
       ),
       content: const Text(
        'Souhaitez-vous ajouter un contact manuellement ou via un scan de carte d\'identité ?',
        textAlign: TextAlign.center,
      ),
       actions: [

         TextButton(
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
    Navigator.of(context).pop(); // Close the dialog
  await Future.delayed(const Duration(milliseconds: 100));
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => AjoutContact(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));

           },
           //Navigator.pop(context, 'Manuellement'),
           child: const Text('Manuellement', style: TextStyle(color: Color(0xFF3FAE2A))),
         ),
                  TextButton(
           onPressed: () async {showDialog(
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
    Navigator.of(context).pop(); // Close the dialog
  await Future.delayed(const Duration(milliseconds: 100));
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => LiveMrzScanner(),//MrzScannerPage(),//AlgerianIdMrzScanner(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));},
//Navigator.pop(context, 'Scanner ID'),
           child: const Text('Scanner ID', style: TextStyle(color: Colors.green),),
         ),

       ],
     );
//   showDialog(
//     context: context,
//     builder: (_) => GiffyDialog.lottie(
//       Lottie.asset('assets/animations/contact.json', height: 200),
//       title: const Text(
//         'Ajouter un contact',
//         textAlign: TextAlign.center,
//         style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w600),
//       ),
//       content: const Text(
//         'Souhaitez-vous ajouter un contact manuellement ou via un scan de carte d\'identité ?',
//         textAlign: TextAlign.center,
//       ),
//       entryAnimation: EntryAnimation.bottom,
//      actions: [
//          TextButton(
//            onPressed: () async {showDialog(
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

//     // Use pushReplacement if you don't want to return back, or push if you do
//    Navigator.of(context).push(PageRouteBuilder(
//   pageBuilder: (_, __, ___) => AlgerianIdMrzScanner(),
//   transitionsBuilder: (_, animation, __, child) {
//     return FadeTransition(opacity: animation, child: child);
//   },
// ));},
// //Navigator.pop(context, 'Scanner ID'),
//            child: const Text('Scanner ID'),
//          ),

//          TextButton(
//            onPressed: () async {
//             showDialog(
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

//     // Use pushReplacement if you don't want to return back, or push if you do
//    Navigator.of(context).push(PageRouteBuilder(
//   pageBuilder: (_, __, ___) => AjoutContact(),
//   transitionsBuilder: (_, animation, __, child) {
//     return FadeTransition(opacity: animation, child: child);
//   },
// ));

//            },
//            //Navigator.pop(context, 'Manuellement'),
//            child: const Text('Manuellement', style: TextStyle(color: Color(0xFF3FAE2A))),
//          ),
//        ],
//     ),
//   );
}
  );
}
