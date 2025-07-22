import 'package:flutter/material.dart';
import 'dart:async';
import '../checkin-out/dialog1.dart';

class FloatingTimer extends StatefulWidget {
  const FloatingTimer({Key? key}) : super(key: key);

  @override
  _FloatingTimerState createState() => _FloatingTimerState();
}

class _FloatingTimerState extends State<FloatingTimer> {
  late Timer _timer;
  int _seconds = 0;
  Offset _position = Offset(20, 100);
  String? _finalTime;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        _seconds++;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _checkout() {
    _timer.cancel();

    final duration = Duration(seconds: _seconds);
    final formattedTime = [
      duration.inHours.toString().padLeft(2, '0'),
      (duration.inMinutes % 60).toString().padLeft(2, '0'),
      (duration.inSeconds % 60).toString().padLeft(2, '0'),
    ].join(':');

    _finalTime = formattedTime;
    buttonColorNotifier1.value = Colors.green.shade50; // 💡 Change the color
    buttonColorNotifier2.value = Color(0xFF3FAE2A);
//     if (Navigator.of(context, rootNavigator: true).canPop()) {
//   Navigator.of(context, rootNavigator: true).pop();
// }


    print('Final time: $_finalTime'); // You can pass it to a callback or global store

    // Hide the widget
    FloatingTimerController().hide();
  }

  @override
  Widget build(BuildContext context) {
    Duration duration = Duration(seconds: _seconds);
    String formattedTime = [
      duration.inHours.toString().padLeft(2, '0'),
      (duration.inMinutes % 60).toString().padLeft(2, '0'),
      (duration.inSeconds % 60).toString().padLeft(2, '0'),
    ].join(':');

    return Positioned(
      left: _position.dx,
      top: _position.dy,
      child: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            _position += details.delta;
          });
        },
        child: Material(
          elevation: 8,
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.black87,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Timer: $formattedTime',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _checkout,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text("Checkout", style: TextStyle(color: Colors.white),),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


// import 'package:flutter/material.dart';
// import 'dart:async';

// class FloatingTimer extends StatefulWidget {
//   const FloatingTimer({Key? key}) : super(key: key);

//   @override
//   _FloatingTimerState createState() => _FloatingTimerState();
// }

// class _FloatingTimerState extends State<FloatingTimer> {
//   late Timer _timer;
//   int _seconds = 0;

//   Offset _position = Offset(20, 100); // initial position

//   @override
//   void initState() {
//     super.initState();
//     _timer = Timer.periodic(Duration(seconds: 1), (_) {
//       setState(() {
//         _seconds++;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _timer.cancel();
//     super.dispose();
//   }

//  @override
// Widget build(BuildContext context) {
//   Duration duration = Duration(seconds: _seconds);
//   String formattedTime = [
//     duration.inHours.toString().padLeft(2, '0'),
//     (duration.inMinutes % 60).toString().padLeft(2, '0'),
//     (duration.inSeconds % 60).toString().padLeft(2, '0'),
//   ].join(':');

//   return Positioned(
//     left: _position.dx,
//     top: _position.dy,
//     child: GestureDetector(
//       onPanUpdate: (details) {
//         setState(() {
//           _position += details.delta;
//         });
//       },
//       child: Material(
//         elevation: 8,
//         color: Colors.transparent,
//         child: Container(
//           padding: EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: Colors.black87,
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text(
//                 'Timer: $formattedTime',
//                 style: TextStyle(color: Colors.white, fontSize: 16),
//               ),
//               SizedBox(height: 8),
//               ElevatedButton(
//                 onPressed: () {
//                   // TODO: Add your checkout logic here
//                   print('Checkout pressed at $formattedTime');
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                 ),
//                 child: Text("Checkout"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     ),
//   );
// }


// }

// class FloatingTimerController {
//   final ValueNotifier<bool> isRunningNotifier = ValueNotifier(false);
//   static final FloatingTimerController _instance = FloatingTimerController._internal();
//   factory FloatingTimerController() => _instance;
//   FloatingTimerController._internal();

//   OverlayEntry? _overlayEntry;

//   void show(BuildContext context) {
//     if (_overlayEntry != null) return;
//     isRunningNotifier.value = true;
//     _overlayEntry = OverlayEntry(
//       builder: (context) => FloatingTimer(),
//     );

//     Overlay.of(context)?.insert(_overlayEntry!);
//   }

//   void hide() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//     isRunningNotifier.value = false;
//   }
// }

// class FloatingTimerController {
//   final ValueNotifier<bool> isRunningNotifier = ValueNotifier(false);

//   OverlayEntry? _overlayEntry;

//   bool get isRunning => isRunningNotifier.value;

//   void show(BuildContext context) {
//     if (_overlayEntry != null) return;

//     _overlayEntry = OverlayEntry(builder: (context) => FloatingTimer());
//     Overlay.of(context, rootOverlay: true)?.insert(_overlayEntry!);
//     isRunningNotifier.value = true;
//   }

//   void hide() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//     isRunningNotifier.value = false;
//   }
// }


class FloatingTimerController {
  static final FloatingTimerController _instance = FloatingTimerController._internal();
  factory FloatingTimerController() => _instance;
  FloatingTimerController._internal();

  OverlayEntry? _overlayEntry;

  bool get isRunning => _overlayEntry != null;

  void show(BuildContext context) {
    if (_overlayEntry != null) return;

    _overlayEntry = OverlayEntry(
      builder: (context) => FloatingTimer(), // Your floating widget
    );

    Overlay.of(context, rootOverlay: true)?.insert(_overlayEntry!);
  }

  void hide() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }
}
