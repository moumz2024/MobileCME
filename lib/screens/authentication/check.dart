import 'package:flutter/material.dart';
// import 'package:flutter_app/mainapp.dart';
import 'package:prospectra/screens/menu/timer/timer.dart';
import 'package:page_transition/page_transition.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter/services.dart';
import 'dart:async';
// import 'Landing_screen.dart';
// import 'landing_draft_screen.dart';
// import './login_screen.dart';
import 'login.dart';
import '../home.dart';
// import 'mianwrapper.dart';
// import '../screens/main/main_screen.dart';
import 'package:provider/provider.dart';


/// A splash screen widget that displays a centered logo.
class Check extends StatefulWidget {
  const Check({super.key});

  @override
  State<Check> createState() => _CheckState();
}

  class _CheckState extends State<Check> with TickerProviderStateMixin{
  
@override
  void initState() {
    // TODO: implement initState
    super.initState();
    startTime();
  }
  startTime() async {
  var duration = Duration(seconds: 7);
  return Timer(duration, route);
}
route() {
  Navigator.push(
      context, _createRoute(HomePage())
    );
}
Route _createRoute(Widget child) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => child,
    transitionDuration: Duration(seconds: 2),
    reverseTransitionDuration: Duration(seconds: 2),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = Offset(0.0, 1.0);
      const end = Offset.zero;
      const curve = Curves.ease;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    // Get the screen dimensions to make the widget responsive
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
// Future.delayed(Duration(seconds: 3), () {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => ChangeNotifierProvider(
//             create: (_) => FloatingTimerController(),
//             child: MainApp(), // The app with the timer
//           ),
//         ),
//       );
//     });
 
    return WillPopScope(
      onWillPop: () async {
        // Return false to block the back button
        return false;
      },
      child:
    
    Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
      width:double.infinity,
      height:double.infinity,
          child:Center(
            child:Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.0),
          child:Column(
                children: [
                   
                  Positioned.fill(
      child: Align(
        alignment: Alignment.center,
                    child:
             Lottie.asset(
        "assets/animations/check.json",
          repeat: false,
          // height: double.infinity,
          // width:double.infinity,
          height: MediaQuery.of(context).size.height * 0.65,
          width:MediaQuery.of(context).size.width * 0.65,
          // width: 100,
      ),
      ),
                  ),
                  SizedBox(height:20),
                  RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.96,
                          height: 1.5,
                          color: Colors.black,
                        ),
                        children: [
                          
                          TextSpan(text: 'Numéro de téléphone vérifié'),
                          // TextSpan(
                          //   text: 'Join us!',
                          //   style: TextStyle(color: Colors.white),
                          // ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Subtitle text
                    const Text(
                      'Vous serez redirigé vers la page principale dans quelques instants.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF666666),
                      ),
                      textAlign: TextAlign.center,
                    ),
      ],
          ),
      ),
          ),
      
      
   
    ),
    ),
    );
  }
  
}