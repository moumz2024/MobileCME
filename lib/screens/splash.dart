import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter/services.dart';
import 'dart:async';
// import 'Landing_screen.dart';
// import 'landing_draft_screen.dart';
// import './login_screen.dart';
import 'authentication/login.dart';

/// A splash screen widget that displays a centered logo.
class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

  class _SplashState extends State<Splash> with TickerProviderStateMixin{
    late final AnimationController _controller;
  
@override
  void initState() {
    // TODO: implement initState
    super.initState();
  //   debugPrint('Splash loaded at ${DateTime.now()}');
  //   startTime();

  // }
  _controller = AnimationController(vsync: this);
  _controller.addStatusListener((status) {
    if (status == AnimationStatus.completed) {
      route();
    }
  });
}
  startTime() async {
  var duration = Duration(seconds: 7);
  return Timer(duration, route);
}
route() {
  Navigator.push(
      context, _createRoute(Login())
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
    

    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
      width:double.infinity,
      height:double.infinity,
          child:Stack(
                children: [
                   
                  Positioned.fill(
      child: Align(
        alignment: Alignment.center,
                    child:
             Lottie.asset(
        // "assets/animations/scene11.json",
         "assets/animations/splash.json",
         controller: _controller,
  onLoaded: (composition) {
    _controller.duration = composition.duration;
    _controller.forward();
  },
          repeat: false,
          // height: double.infinity,
          // width:double.infinity,
          height: MediaQuery.of(context).size.height * 0.65,
          width:MediaQuery.of(context).size.width * 0.65,
          // width: 100,
      ),
      ),
                  ),
      ],
          ),
      // ),

      
      
   
    ),
    );
  }
  
}