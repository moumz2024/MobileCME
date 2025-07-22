import 'package:flutter/material.dart';
import 'package:giffy_dialog/giffy_dialog.dart' as giffy;
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:lottie/lottie.dart';

void checkNetworkSpeed(BuildContext context) async {
  final url = 'https://drive.google.com/uc?export=download&id=1lEn1DtJQW6-nTcoS_FG7-EB3Kamy0147';
  final stopwatch = Stopwatch()..start();
  // Show loading dialog before starting the download
//   showDialog(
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
//       await Future.delayed(const Duration(milliseconds: 1)); // Keep it short for snappier feel
//     } finally {
//       // Ensure the loading dialog closes
//       Navigator.of(context, rootNavigator: true).pop();
//     }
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

