// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'dart:math';

// class StopwatchPage extends StatefulWidget {
//   const StopwatchPage({Key? key}) : super(key: key);

//   @override
//   State<StopwatchPage> createState() => _StopwatchPageState();
// }

// class _StopwatchPageState extends State<StopwatchPage> {
//   late Timer _timer;
//   int milliseconds = 0;
//   bool isRunning = false;

//   void _startStopwatch() {
//     if (isRunning) {
//       _timer.cancel();
//     } else {
//       _timer = Timer.periodic(const Duration(milliseconds: 10), (_) {
//         setState(() {
//           milliseconds += 10;
//         });
//       });
//     }
//     setState(() {
//       isRunning = !isRunning;
//     });
//   }

//   @override
//   void dispose() {
//     if (_timer.isActive) _timer.cancel();
//     super.dispose();
//   }

//   String get formattedTime {
//     final seconds = (milliseconds ~/ 1000).toString().padLeft(2, '0');
//     final hundredths = ((milliseconds % 1000) ~/ 10).toString().padLeft(2, '0');
//     return "$seconds,$hundredths";
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5FAF8),
//       body: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(height: 50),
//             AnalogStopwatchDial(milliseconds: milliseconds),
//             const SizedBox(height: 30),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blue,
//                 shape: const CircleBorder(),
//                 padding: const EdgeInsets.all(20),
//               ),
//               onPressed: _startStopwatch,
//               child: Icon(isRunning ? Icons.pause : Icons.play_arrow, size: 40),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// class AnalogStopwatchDial extends StatelessWidget {
//   final int milliseconds;

//   const AnalogStopwatchDial({super.key, required this.milliseconds});

//   @override
//   Widget build(BuildContext context) {
//     final seconds = (milliseconds ~/ 1000) % 60;
//     final hundredths = ((milliseconds % 1000) ~/ 10);
//     final angle = (2 * pi * (seconds / 60));

//     return Stack(
//       alignment: Alignment.center,
//       children: [
//         CustomPaint(
//           size: const Size(300, 300),
//           painter: StopwatchDialPainter(),
//         ),
//         Text(
//           "00:${seconds.toString().padLeft(2, '0')},${hundredths.toString().padLeft(2, '0')}",
//           style: const TextStyle(
//             fontSize: 28,
//             fontWeight: FontWeight.bold,
//             color: Colors.blue,
//           ),
//         ),
//         Transform.rotate(
//           angle: angle,
//           child: Container(
//             width: 4,
//             height: 150,
//             color: Colors.blue,
//           ),
//         ),
//       ],
//     );
//   }
// }
// class StopwatchDialPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final Paint tickPaint = Paint()
//       ..color = Colors.black
//       ..strokeWidth = 2;

//     final double radius = size.width / 2;
//     final Offset center = Offset(radius, radius);

//     for (int i = 0; i < 60; i++) {
//       double tickLength = (i % 5 == 0) ? 10 : 5;
//       double angle = (2 * pi / 60) * i;

//       Offset start = Offset(
//         center.dx + (radius - tickLength - 10) * cos(angle),
//         center.dy + (radius - tickLength - 10) * sin(angle),
//       );
//       Offset end = Offset(
//         center.dx + (radius - 10) * cos(angle),
//         center.dy + (radius - 10) * sin(angle),
//       );

//       canvas.drawLine(start, end, tickPaint);
//     }
//   }

//   @override
//   bool shouldRepaint(CustomPainter oldDelegate) => false;
// }
















// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_initicon/flutter_initicon.dart';
// import 'package:syncfusion_flutter_gauges/gauges.dart';

// class StopWatchPage extends StatefulWidget {
//   @override
//   _StopWatchPageState createState() => _StopWatchPageState();
// }

// class _StopWatchPageState extends State<StopWatchPage> {
//   Stopwatch _stopwatch = Stopwatch();
//   Timer? _timer;
//   List<String> _laps = [];
//   double get seconds => _stopwatch.elapsed.inMilliseconds / 1000;
//   double get subDialValue => (_stopwatch.elapsed.inSeconds / 60) % 60;

//   String _formatDuration(Duration d) {
//     return d.inMinutes.toString().padLeft(2, '0') +
//         ':' +
//         (d.inSeconds % 60).toString().padLeft(2, '0') +
//         ':' +
//         (d.inMilliseconds % 1000 ~/ 10).toString().padLeft(2, '0');
//   }

//   void _startTimer() {
//     _timer = Timer.periodic(Duration(milliseconds: 100), (_) {
//       setState(() {});
//     });
//   }

//   void _startPause() {
//     if (_stopwatch.isRunning) {
//       _stopwatch.stop();
//       _timer?.cancel();
//     } else {
//       _stopwatch.start();
//       _startTimer();
//     }
//     setState(() {});
//   }

//   void _reset() {
//     // _stopwatch.reset();
//     _stopwatch.stop();
//    // _laps.clear();
//     _timer?.cancel();
//     setState(() {});
//   }

//   void _addLap() {
//     setState(() {
//       _laps.insert(0, _formatDuration(_stopwatch.elapsed));
//     });
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     _stopwatch.stop();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final screenSize = MediaQuery.of(context).size;
//     final theme = Theme.of(context);
//     return Scaffold(
//        appBar: PreferredSize(
//     preferredSize: Size.fromHeight(kToolbarHeight),
//     child: Material(
//       elevation: 6,
//       shadowColor: Colors.black.withOpacity(0.3),
//       child:AppBar(
//         // automaticallyImplyLeading: false,
//         // title: Image.asset('assets/images/mobilis.png', width: 100,),
//         //adjust the padding as you want
//         // shadowColor: Colors.black.withOpacity(0.3),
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
//           // Image.asset("assets/images/prospectra.png", width:screenSize.width*0.4),
//   //         Container(
//   // decoration: BoxDecoration(
//   //   color: Colors.green, // Set your background color here
//   //   shape: BoxShape.circle,
//   // ),
//   // child:
//   //         ProfilePicture(
//   //           name: 'Asma AID',
//   //           role: 'Commercial',
//   //           radius: 20,
//   //           fontsize: 12,
//   //           tooltip: true,
//   //           bgColor:Colors.green,
//   //           // backgroundColor:Colors.green,
//   //         ),
//   //         ),
//           // CircleAvatar(
//           //   backgroundColor: Colors.grey.shade200,
//           //   child: Icon(Icons.person, color: Colors.green),
//           // ),
//           title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
//           subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
//         ),
//         ),
//         // backgroundColor: Colors.white,
//         // elevation: 1,
//         // toolbarHeight: 72,
//       ),
//     ),
//       ),
//       backgroundColor: Color(0xFFF8F9FB),
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//         child: Column(
//           children: [
//             // SizedBox(height: 40),
             
//               // SizedBox(height: 25,),
//             Center(
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             SizedBox(
//                       // width: screenSize.,
//                       height: screenSize.height*0.4,
//                       child: 
//             SfRadialGauge(
//               axes: <RadialAxis>[
//                 RadialAxis(
//                   startAngle: 270, endAngle: 270,
//                   minimum: 0,
//                   maximum: 60,
//                   interval: 5,
//                   showTicks: true,
//                   showLabels: true,
//                   radiusFactor: 0.9,
//                   axisLineStyle: AxisLineStyle(
//                     thickness: 10,
//                     color: Colors.white,
//                   ),
//                   majorTickStyle: MajorTickStyle(length: 0.09, 
//        lengthUnit: GaugeSizeUnit.factor, thickness: 2.5, color: Colors.black),//length: 10),
//                   minorTicksPerInterval: 4,
//                   // annotations: <GaugeAnnotation>[
//                   //   GaugeAnnotation(
//                   //     widget: Text(
//                   //       _formatTime(_stopwatch.elapsed),
//                   //       style: TextStyle(
//                   //         fontSize: 32,
//                   //         fontWeight: FontWeight.bold,
//                   //         color: Colors.green[800],
//                   //       ),
//                   //     ),
//                   //     angle: 90,
//                   //     positionFactor: 0.1,
//                   //   ),
//                   // ],
//                   pointers: <GaugePointer>[
//                     NeedlePointer(
//                       value: seconds % 60,
//                       enableAnimation: true,
//                       animationType: AnimationType.linear,
//                   needleStartWidth: 1, needleEndWidth: 5,
//                     knobStyle: KnobStyle(knobRadius: 0.05, borderColor: Colors.black,
//                      borderWidth: 0.02, 
//                      color: Colors.white
//                     )
//                   )
//                     // NeedlePointer(
//                     //   value: seconds % 60,
//                     //   enableAnimation: true,
//                     //   animationType: AnimationType.linear,
//                     //   needleLength: 0.9,
//                     //   needleColor: Colors.black,
//                     //   knobStyle: KnobStyle(
//                     //     color: Colors.black,
//                     //     knobRadius: 0.06,
//                     //   ),
//                     // ),
//                   ],
//                 ),
//                 RadialAxis( centerY: 0.65, centerX: 0.5,
//              radiusFactor: 0.25, startAngle: 270, 
//              endAngle: 270, interval: 20,
//              showTicks: true,
//                   showLabels: true,
//                   axisLabelStyle: GaugeTextStyle(
//         fontSize: 7, // <<< Make labels smaller here
//         color: Colors.black,
//       ),
//                   // radiusFactor: 0.9,
//                   axisLineStyle: AxisLineStyle(
//                     thickness: 10,
//                     color: const Color.fromARGB(0, 255, 255, 255),
//                   ),
//              majorTickStyle: MajorTickStyle(length: 0.1, 
//        lengthUnit: GaugeSizeUnit.factor, thickness: 2.5, color: Colors.black),//length: 10),
//                   minorTicksPerInterval: 4,
//                   pointers: <GaugePointer>[NeedlePointer(value: 60, 
//                   needleStartWidth: 0.5, needleEndWidth: 2.5,
//                     knobStyle: KnobStyle(knobRadius: 0.05, borderColor: Colors.black,
//                      borderWidth: 0.02, 
//                      color: Colors.white
//                     ),
//                   ),
//                   ],
//           )
//                 // Smaller sub-gauge
//             //     RadialAxis(
//             //       centerY: 0.55, centerX: 0.35,
//             //  radiusFactor: 0.3, startAngle: 270, 
//             //  endAngle: 270, interval: 20,
//             //       minimum: 0,
//             //       maximum: 60,
//             //       // interval: 5,
//             //       // radiusFactor: 0.3,
//             //       showLabels: true,
//             //       showTicks: true,
//             //       minorTicksPerInterval: 4,
//             //       axisLineStyle: AxisLineStyle(
//             //         thickness: 5,
//             //         color: Colors.grey[200],
//             //       ),
//             //       pointers: <GaugePointer>[
//             //         NeedlePointer(
//             //           value: subDialValue,
//             //           needleLength: 0.9,
//             //           needleColor: Colors.black,
//             //           knobStyle: KnobStyle(
//             //             color: Colors.black,
//             //             knobRadius: 0.05,
//             //           ),
//             //         ),
//             //       ],
//             //     ),
//               ],
//             ),),
//             Positioned(
//       top: 100,
//       child:  _formatTime(_stopwatch.elapsed),
//       // child: Text(
//       //                   _formatTime(_stopwatch.elapsed),
//       //                   style: TextStyle(
//       //                     fontSize: 24,
//       //                     fontWeight: FontWeight.bold,
//       //                     color: Colors.green,//[800],
//       //                   ),
//       //                 ),
//     ),
   
//           ],
//         ),
//       ),
//             // Text(
//             //   _formatDuration(_stopwatch.elapsed),
//             //   style: TextStyle(
//             //     fontSize: 48,
//             //     color: Colors.green,
//             //     fontWeight: FontWeight.bold,
//             //   ),
//             // ),
//             // SizedBox(height: 10),
//             // Expanded(
//             //   child: Container(
//             //     padding: EdgeInsets.all(12),
//             //     decoration: BoxDecoration(
//             //       color: Colors.white,//Color(0xFF243060),
//             //       borderRadius: BorderRadius.circular(12),
//             //     ),
//             //     child: ListView.builder(
//             //       itemCount: _laps.length,
//             //       itemBuilder: (context, index) {
//             //         return Padding(
//             //           padding: const EdgeInsets.symmetric(vertical: 4.0),
//             //           child: Row(
//             //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             //             children: [
//             //               Text('Lap n°${_laps.length - index}',
//             //                   style: TextStyle(color: Colors.black)),
//             //               Text(_laps[index],
//             //                   style: TextStyle(color: Colors.black)),
//             //             ],
//             //           ),
//             //         );
//             //       },
//             //     ),
//             //   ),
//             // ),
//             // SizedBox(height: 5),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 OutlinedButton(
//                   onPressed: !_stopwatch.isRunning ?  _startPause : null,
//                   style: OutlinedButton.styleFrom(
//                     side: BorderSide(color: !_stopwatch.isRunning ? Colors.green:Colors.grey),
//                     foregroundColor: !_stopwatch.isRunning ? Colors.green:Colors.grey,
//                     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   ),
//                   child: Text( 'Check-in'),//_stopwatch.isRunning ? 'Pause' :
//                 ),
//                 // IconButton(
//                 //   onPressed: _addLap,
//                 //   icon: Icon(Icons.flag),
//                 //   color: Colors.black,
//                 // ),
//                 ElevatedButton(
//                   onPressed: _reset,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.redAccent,
//                     foregroundColor: Colors.white,
//                     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   ),
//                   child: Text('Check-out'),
//                 ),
//               ],
//             ),
//              SizedBox(height: 20,),
//     Card(
//              color: Colors.white,//Colors.grey[100],
//       elevation: 2,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(8),
//       ),
//             child:Column(
//               children: [
//                  _buildCheckinCard(
//                   icon: Icon(Icons.input_outlined, color: Colors.white,),
//                   clr: Colors.blue,
//               title: 'Check-in / Check-out',
//               description: 'Il vous reste 3 rendez-vous aujourd\'hui.',
//       //         onPressed: () {
//       //           Navigator.push(
//       // context,
//       // MaterialPageRoute(
//       //   builder: (context) => StopWatchPage(),
//       // ),
//     // );
//               // },
//             ),
//               ],),),
//           ],
//         ),
//       ),
//     );
//   }
//   // String _formatTime(Duration duration) {
//   //   int seconds = duration.inSeconds % 60;
//   //   int milliseconds = (duration.inMilliseconds % 1000) ~/ 10;
//   //   return "00:${seconds.toString().padLeft(2, '0')},${milliseconds.toString().padLeft(2, '0')}";
//   // }
// RichText _formatTime(Duration duration) {
//   int seconds = duration.inSeconds % 60;
//   int milliseconds = (duration.inMilliseconds % 1000) ~/ 10;

//   return RichText(
//     text: TextSpan(
//       children: [
//         TextSpan(
//           text: '00:',
//           style: TextStyle(color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         TextSpan(
//           text: '${seconds.toString().padLeft(2, '0')},',
//           style: TextStyle(color: Colors.blue, fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         TextSpan(
//           text: '${milliseconds.toString().padLeft(2, '0')}',
//           style: TextStyle(color: Colors.blue, fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//       ],
//     ),
//   );
// }

//    Widget _buildCheckinCard({
//     required Icon icon,
//     required Color clr,
//     required String title,
//     required String description,
//     // required VoidCallback onPressed,
//   }) {
//     return Container(
//       color: Colors.white,//Colors.grey[100],
//       margin: EdgeInsets.all(2),
//       // elevation: 2,
//       // shape: RoundedRectangleBorder(
//       //   borderRadius: BorderRadius.circular(8),
//       // ),
//       child: Padding(
//         padding: const EdgeInsets.fromLTRB(15.0,15,10,15),
//         child: Row(
//           children: [
//            Container(
//   padding: EdgeInsets.all(12),
//   decoration: BoxDecoration(
//     color: clr,
//     shape: BoxShape.circle,
//   ),
//   child: icon,
// ),
// SizedBox(width: 20,),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 14,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     description,
//                     style: const TextStyle(
//                       fontSize: 13,
//                       color: Colors.grey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // TextButton(
//             //   onPressed: onPressed,
//             //   child: const Text(
//             //     'Go',
//             //     style: TextStyle(
//             //       color: Color(0xFF3FAE2A),
//             //       fontWeight: FontWeight.bold,
//             //     ),
//             //   ),
//             // ),
//           ],
//         ),
//       ),
//     );
//   }

// }







import 'dart:async';
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/timer/floatTimer.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';


class CheckInPage extends StatefulWidget {
  @override
  _CheckInPageState createState() => _CheckInPageState();
}

class _CheckInPageState extends State<CheckInPage> {
  bool isCheckedIn = false;
  bool _hasPermission = false;
  int secondsElapsed = 0;
  Timer? _timer;
  String? scannedCode;
  final MobileScannerController cameraController = MobileScannerController();
@override
  void initState() {
    super.initState();
     _requestCameraPermission();
  }

  // Future<void> _requestCameraPermission() async {
  //   var status = await Permission.camera.status;
  //   if (!status.isGranted) {
  //     await Permission.camera.request();
  //   }
  // }
  // void _onDetect(Barcode barcode) {
  //   if (!isCheckedIn) {
  //     final String code = barcode.rawValue ?? 'Unknown';
  //     _startCheckIn(code);
  //   }
  // }
  Future<void> _requestCameraPermission() async {
  final status = await Permission.camera.request();
  if (status.isGranted) {
    setState(() {
      _hasPermission = true;
    });
    cameraController.start(); // Start the scanner now
  } else {
    setState(() {
      _hasPermission = false;
    });
  }
}

void onQRCodeScanned(String qrCode, BuildContext context) {
  // Show snackbar
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text("Check-in successful !"),
      duration: Duration(seconds: 5),
    ),
  );

  // Show the floating timer
  FloatingTimerController().show(context);
}

void _requestPermission() async {
  var status = await Permission.camera.status;
  if (!status.isGranted) {
    await Permission.camera.request();
  }
}

  void _startCheckIn(String code) {
    setState(() {
      scannedCode = code;
      isCheckedIn = true;
      secondsElapsed = 0;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        secondsElapsed++;
      });
    });

    cameraController.stop(); // stop scanning
    onQRCodeScanned(code, context);
  }

  void _checkOut() {
    _timer?.cancel();
    setState(() {
      isCheckedIn = false;
    });

    cameraController.start(); // allow scanning again

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Check-out complete"),
        content: Text("You stayed for ${_formatDuration(secondsElapsed)}"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          )
        ],
      ),
    );
  }

  String _formatDuration(int seconds) {
    final d = Duration(seconds: seconds);
    return d.toString().split('.').first; // HH:MM:SS
  }

  @override
  void dispose() {
    _timer?.cancel();
    cameraController.dispose();
    super.dispose();
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(title: Text('Check-In / Check-Out')),
  //     body: isCheckedIn
  //         ? Center(
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Text('Checked in with:', style: TextStyle(fontSize: 16)),
  //                 Text(scannedCode ?? '', style: TextStyle(fontSize: 18)),
  //                 SizedBox(height: 20),
  //                 Text('Timer Running:', style: TextStyle(fontSize: 20)),
  //                 Text(_formatDuration(secondsElapsed),
  //                     style: TextStyle(fontSize: 40)),
  //                 SizedBox(height: 20),
  //                 ElevatedButton(
  //                   onPressed: _checkOut,
  //                   child: Text("Check Out"),
  //                 ),
  //               ],
  //             ),
  //           )
  //         : Column(
  //             children: [
  //               Expanded(
  //                 child: MobileScanner(
  //       controller: cameraController,
  //       onDetect: (BarcodeCapture capture) {
  //         final List<Barcode> barcodes = capture.barcodes;
  //         if (barcodes.isNotEmpty) {
  //           final String code = barcodes.first.rawValue ?? '---';
  //           debugPrint('Barcode found: $code');
  //           // Optional: Stop scanner
  //           cameraController.stop();
  //           showDialog(
  //             context: context,
  //             builder: (_) => AlertDialog(
  //               title: Text("QR Code Detected"),
  //               content: Text("Value: $code"),
  //               actions: [
  //                 TextButton(
  //                   child: Text("OK"),
  //                   onPressed: () {
  //                     cameraController.start(); // resume if needed
  //                     Navigator.pop(context);
  //                     isCheckedIn = true;
  //                   },
  //                 )
  //               ],
  //             ),
  //           );
  //         }
  //       },
  //     ),
  //               ),
  //               Padding(
  //                 padding: const EdgeInsets.all(8.0),
  //                 child: Text('Scan a QR code to check in',
  //                     style: TextStyle(fontSize: 16)),
  //               ),
  //             ],
  //           ),
  //   );
  // }
  @override
Widget build(BuildContext context) {
  return Scaffold(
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
    body: !_hasPermission
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text('Requesting camera permission...'),
                TextButton(
  onPressed: _requestCameraPermission,
  child: Text("Try Again"),
),

              ],
            ),
          )
    //       : isCheckedIn
    // ? buildCheckedInView(scannedCode, secondsElapsed, _checkOut)
    // : _buildScannerView(),

        : isCheckedIn
            ? Builder(
        builder: (context) {
          Future.microtask(() {
            Navigator.pop(context, scannedCode);
          });
          return SizedBox.shrink(); // returns an empty widget
        },
      )//_buildCheckedInView()
            : _buildScannerView(),
  );
}
Widget _buildCheckedInView() {
  return ///Provider.of<FloatingTimerController>(context, listen: false).start();

  Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Checked in with:', style: TextStyle(fontSize: 16)),
        Text(scannedCode ?? '', style: TextStyle(fontSize: 18)),
        SizedBox(height: 20),
        Text('Timer Running:', style: TextStyle(fontSize: 20)),
        Text(_formatDuration(secondsElapsed),
            style: TextStyle(fontSize: 40)),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: _checkOut,
          child: Text("Check Out"),
        ),
      ],
    ),
  );
}
Widget buildCheckedInView(String? scannedCode, int secondsElapsed, VoidCallback onCheckOut) {
  String formatDuration(int seconds) {
    final duration = Duration(seconds: seconds);
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final secs = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$secs";
  }

  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('Checked in with:', style: TextStyle(fontSize: 16)),
        SizedBox(height: 8),
        Text(scannedCode ?? '', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        Text('Timer Running:', style: TextStyle(fontSize: 20)),
        SizedBox(height: 8),
        Text(formatDuration(secondsElapsed), style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: onCheckOut,
          child: Text("Check Out"),
        ),
      ],
    ),
  );
}

// Widget _buildScannerView() {
//   return Column(
//     children: [
//       Expanded(
//         child: MobileScanner(
//           controller: cameraController,
//           onDetect: (capture) {
//             final barcodes = capture.barcodes;
//             if (barcodes.isNotEmpty) {
//               final code = barcodes.first.rawValue ?? '---';
//               debugPrint('Barcode found: $code');
//               _startCheckIn(code);
//             }
//           },
//         ),
//       ),
//       Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: Text('Scan a QR code to check in',
//             style: TextStyle(fontSize: 16)),
//       ),
//     ],
//   );
// }
Widget _buildScannerView() {
  return Column(
    children: [
      Expanded(
        child: MobileScanner(
          controller: cameraController,
          onDetect: (capture) {
            final barcodes = capture.barcodes;
            if (barcodes.isNotEmpty) {
              final code = barcodes.first.rawValue ?? '---';
              debugPrint('Barcode found: $code');

              /// ✅ Start the global floating timer
              // Provider.of<FloatingTimerController>(context, listen: false).start();
              // FloatingTimerController().show(context);


              /// Then proceed with check-in logic
              _startCheckIn(code);
            }
          },
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('Scan a QR code to check in',
            style: TextStyle(fontSize: 16)),
      ),
    ],
  );
}


}
