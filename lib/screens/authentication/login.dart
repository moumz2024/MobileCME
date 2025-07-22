import 'dart:io';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:prospectra/screens/authentication/handlers/api_handler.dart';
import 'package:prospectra/screens/authentication/models/user.dart';
import 'package:responsive_grid/responsive_grid.dart';
import 'package:flutter_add_to_cart_button/flutter_add_to_cart_button.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter/services.dart';
import 'dart:async';
import 'package:phone_input/phone_input_package.dart';
import 'package:video_player/video_player.dart';
import 'check.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/countries.dart';
import './draggableInput.dart';
import 'package:keyboard_avoider/keyboard_avoider.dart';





String sharedPhoneNumber = "";


class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _LoginState();
}
class _LoginState extends State<Login>{ 
 final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  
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

late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    // phoneController = TextEditingController();
    _controller = VideoPlayerController.asset("assets/videos/prez1.mp4");
  _controller.addListener(() {
      setState(() {});
    });
    _controller.setLooping(true);
    _controller.initialize().then((_) => setState(() {}));
    _controller.play();
  }
  @override
  void dispose() {
    _controller.dispose();
    // phoneController.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    AddToCartButtonStateId stateId = AddToCartButtonStateId.idle;
    SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    final screenSize = MediaQuery.of(context).size;
    final isMobile = screenSize.width <= 640;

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
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body:  
      KeyboardAvoider(
      autoScroll: true,
      child:
      Container(
        child: ResponsiveGridRow(
          children: [
            ResponsiveGridCol(
              child: Align(
        alignment: Alignment.topCenter,
      child:ShaderMask(
  shaderCallback: (rect) {
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Colors.white, Colors.transparent],
    ).createShader(Rect.fromLTRB(0, 0, rect.width, rect.height));
  },
  blendMode: BlendMode.dstIn,
  child:SizedBox(
            height: MediaQuery.of(context).size.height * 0.33,
             width: MediaQuery.of(context).size.width,
            child: AspectRatio(
              aspectRatio: _controller.value.aspectRatio,
              child: Stack(
                alignment: Alignment.bottomCenter,
                children: <Widget>[
                  VideoPlayer(_controller),
                ],
              ),
            ),
          ),
  
),
      
      ),),
            ResponsiveGridCol(
              lg: 12,
                        child: Navigator(
            key: _navigatorKey,
            onGenerateRoute: (settings) {
              return MaterialPageRoute(
                builder: (context) => Page1(
                  onNext: () => _navigateToPage2(),
                  onClose: () => Navigator.of(context).pop(),
                ),
              );
            },
          ),
            ),
          ],
        ),
      )
    ),
    ),  
      );
  
  }
void _navigateToPage3() {
    Navigator.push(
      context, _createRoute(Check())
    );
}
   void _navigateToPage2() {
    _navigatorKey.currentState!.push(
      MaterialPageRoute(
        builder: (context) => Page3(
          onNext2: () => _navigateToPage3(),
          
        ),
      ),
    );
  }
}

class Page1 extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onClose;
  const Page1({super.key, required this.onNext, required this.onClose});
  @override
  _MyPhoneInputPageState createState() => _MyPhoneInputPageState();
  
}

class _MyPhoneInputPageState extends State<Page1> {
  TextEditingController phoneController = TextEditingController();//PhoneNumber(isoCode: IsoCode.DZ, nsn: ''),
  ApiHandler apiHandler = ApiHandler();
  User user = const User.empty();
  
   final _scrollController = ScrollController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        // Scroll when focused
        Future.delayed(Duration(milliseconds: 300), () {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        });
      }
    });
    phoneController = TextEditingController();
  }

@override
  void dispose() {
     _scrollController.dispose();
    _focusNode.dispose();
    phoneController.dispose();
    super.dispose();
  }


  Future<bool> checkPhone(String phoneNumber) async{
    bool exists = await apiHandler.checkPhoneNumberExists(phoneNumber);
    setState(() {});
    return exists;
 
  }

  String? _serverOtp;
  String _message = '';

  Future<void> _getOtp() async {
    final phone = "+213661208668";
    final otp = await apiHandler.sendOtp(phone);
    setState(() {
      _serverOtp = otp;
      _message = "OTP sent (for demo): $otp";
    });
  }



  @override
  Widget build(BuildContext context) {
    
    final screenSize = MediaQuery.of(context).size;
    final isMobile = screenSize.width <= 640;
    GlobalKey<FormState> formKey = GlobalKey();
    FocusNode focusNode = FocusNode();
    LayerLink layerLink = LayerLink();
    return 
  //   Stack(
  // children: [
  //   FloatingTypingPreview(controller: phoneController),
    SingleChildScrollView(
            controller: _scrollController,
            child: Container(
                width: isMobile ? screenSize.width * 1.5 : double.infinity,
                height: screenSize.height*0.65,
                padding: const EdgeInsets.fromLTRB(25, 55, 25, 15),
                decoration: const BoxDecoration(
                  
                  color: Colors.white, // rgba(0, 159, 92, 1)
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.elliptical(100, 50),
                    topRight: Radius.elliptical(100, 50),
                  ),
                  
                  ),
                  child: SingleChildScrollView(
                     controller: _scrollController,
                    child:Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Align(
                            alignment: Alignment.topCenter,
                            child: 
                            Lottie.asset(
        // "assets/animations/scene14.json",
        "assets/animations/splash.json",
          repeat: true,                                 
          width: MediaQuery.of(context).size.width * 0.45,
          fit: BoxFit.fill,
      ),
                          ),
                    SizedBox(height:20,),
                    // "Not starting yet? Join us!" text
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
                          TextSpan(text: 'Gérez vos ventes avec notre application '),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Subtitle text
                    const Text(
                      'Gérez vos ventes à tout moment, avec notre application en ligne B2B Mobile.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF666666),
                      ),
                      textAlign: TextAlign.center,
                    ),
                      SizedBox(height:30,),
                 SizedBox(
                      width: isMobile ? screenSize.width * 0.8 : null,

// child: IntlPhoneField(
//   controller: phoneController,
//   focusNode: _focusNode,
//   initialCountryCode: 'DZ',
//   showDropdownIcon: false,
//   decoration: const InputDecoration(
//     labelText: 'Numéro de téléphone',
//     labelStyle: TextStyle(fontSize:12),
//     border: OutlineInputBorder(),
//   ),
//   disableLengthCheck: true, // so you can use custom validation
//   validator: (phone) {
//     final number = phone?.completeNumber ?? '';

//     if (number.isEmpty || phone == null) {
//       return 'Ce champ est obligatoire';
//     }

//     final basicRegExp = RegExp(r'^\+2136[6-9]\d{7}$');
//     if (!basicRegExp.hasMatch(number)) {
//       return 'Seuls les numéros Mobilis sont autorisés';
//     }

//     return null;
//   },
//   onChanged: (phone) {
//     // Optional: print(phone.completeNumber);
//   },
//   autovalidateMode: AutovalidateMode.onUserInteraction,
//   flagsButtonMargin: const EdgeInsets.only(right: 10),
//   dropdownIconPosition: IconPosition.trailing,
//   flagsButtonPadding: const EdgeInsets.all(8),
//   // This disables manual country selection (optional)
//   onCountryChanged: (country) {
//     if (country.code != 'DZ') {
//       // Optional: force reset to Algeria if user somehow changes
//     }
//   },
// ),
child: IntlPhoneField(
  controller: phoneController,
  focusNode: _focusNode,
  initialCountryCode: 'DZ',
  showDropdownIcon: false,
  decoration: const InputDecoration(
    labelText: 'Numéro de téléphone',
    labelStyle: TextStyle(fontSize: 12),
    border: OutlineInputBorder(),
  ),
  disableLengthCheck: true, // Allows custom validation
  validator: (phone) {
    final number = phone?.completeNumber ?? '';

    if (number.isEmpty || phone == null) {
      return 'Ce champ est obligatoire';
    }

    final basicRegExp = RegExp(r'^\+2136[6-9]\d{7}$'); // +2136X followed by 7 digits
    if (!basicRegExp.hasMatch(number)) {
      return 'Seuls les numéros Mobilis sont autorisés';
    }

    return null;
  },
  inputFormatters: [
    // Only digits allowed
    FilteringTextInputFormatter.digitsOnly,
    // Limit to 9 digits
    LengthLimitingTextInputFormatter(9),
  ],
  onChanged: (phone) {
    // Optional: print(phone.completeNumber);
  },
  autovalidateMode: AutovalidateMode.onUserInteraction,
  flagsButtonMargin: const EdgeInsets.only(right: 10),
  dropdownIconPosition: IconPosition.trailing,
  flagsButtonPadding: const EdgeInsets.all(8),
  onCountryChanged: (country) {
    if (country.code != 'DZ') {
      // Optionally reset or block change
    }
  },
),

                ),

            SizedBox(height:30,),
                    // Get started button
                    SizedBox(
                      width: isMobile ? screenSize.width * 0.8 : null,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (!mounted) return;
  final phone = phoneController.value.text;
  sharedPhoneNumber = phoneController.value.text;

  final exists = await apiHandler.checkPhoneNumberExists(phone);
  if (!exists) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('❌ Ce numéro n\'existe pas')),
    );
    return;
  }

  final otp = await apiHandler.sendOtp(phone);
  if (otp != null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ Code envoyé avec succès')),
    );
    widget.onNext(); // Move to OTP screen
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('❌ Échec de l\'envoi du code')),
    );
  }
},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF3FAE2A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 25,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              isMobile ? 10 : 4,
                            ),
                          ),
                          minimumSize: isMobile
                              ? const Size(double.infinity, 50)
                              : null,
                        ),
                        child: const Row(
                        
        children:[

                       Expanded(
      child: Text(
                          'Demander le code OTP',
                          style: TextStyle(
                            fontSize: 14,
                        fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),),
        ],),
                      ),

                    ),
                    const SizedBox(height: 10,),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF666666),
                        ),
                        children: [
                          TextSpan(text: 'Pas encore membre ?  '),
                          TextSpan(
                            text: 'Contactez-nous',
                            style: TextStyle(color: Color(0xFF3FAE2A)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                  ),
                ),
  //   ),
  // ]
                );
  }
}
class Page2 extends StatefulWidget {
  final VoidCallback onNext2;
  // final String? phone;
  const Page2({super.key, required this.onNext2});
  @override
  _Page2State createState() => _Page2State();
  
}

class _Page2State extends State<Page2> {
  
  ApiHandler apiHandler = ApiHandler();
  String enteredOtp = "";

  Timer? _timer;
int _start = 60;
bool _canResend = false;


@override
void initState() {
  super.initState();
  // phoneController = TextEditingController();
  _startTimer();
}

void _startTimer() {
  setState(() {
    _canResend = false;
    _start = 60;
  });

  _timer?.cancel(); // Cancel previous timer if any

  _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
    if (_start == 0) {
      setState(() {
        _canResend = true;
        timer.cancel();
      });
    } else {
      setState(() {
        _start--;
      });
    }
  });
}


@override
void dispose() {
  _timer?.cancel();
  // phoneController.dispose();
  super.dispose();
}

  String? _serverOtp;
  String _message = '';

late List<TextEditingController?> controls;
int numberOfFields = 5;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isMobile = screenSize.width <= 640;
    GlobalKey<FormState> formKey = GlobalKey();
    FocusNode focusNode = FocusNode();
    LayerLink layerLink = LayerLink();
    late List<TextStyle?> otpTextStyles;
  
  
  bool clearText = false;
 
  ThemeData theme = Theme.of(context);
    return  SingleChildScrollView(
            child: Container(
                width: isMobile ? screenSize.width * 1.5 : double.infinity,
                height: screenSize.height*0.65,
                padding: const EdgeInsets.fromLTRB(25, 55, 25, 15),
                decoration: const BoxDecoration(
                  
                  color: Colors.white, // rgba(0, 159, 92, 1)
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.elliptical(100, 50),
                    topRight: Radius.elliptical(100, 50),
                  ),
                  
                  ),
                  child: SingleChildScrollView(
                    child:Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Align(
                            alignment: Alignment.topCenter,
                            child: 
                            Lottie.asset(
        // "assets/animations/scene14.json",
        "assets/animations/splash.json",
          repeat: true,
          width: MediaQuery.of(context).size.width * 0.45,
          fit: BoxFit.fill,
      ),
                          ),
                    SizedBox(height:20,),
                    // "Not starting yet? Join us!" text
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
                          
                          TextSpan(text: 'Connectez-vous maintenant !'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Subtitle text
                    const Text(
                      'Saisissez le code de vérification à 5 chiffres envoyé à votre numéro de téléphone.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF666666),
                      ),
                      textAlign: TextAlign.center,
                    ),
                      SizedBox(height:30,),
                              OtpTextField(
                              keyboardType: TextInputType.number,
                              // textInputAction: TextInputAction.next, 
                  numberOfFields: numberOfFields,
                  borderColor: Colors.black,
                  focusedBorderColor: Color(0xFF009F5C),
                  clearText: clearText,
                  showFieldAsBox: false,
                  textStyle: theme.textTheme.titleMedium,
                  onCodeChanged: (String value) {
                    //Handle each value
                  },
                  handleControllers: (controllers) {
                    //get all textFields controller, if needed
                    controls = controllers;
                  },
                  onSubmit: (String verificationCode) {
                    
                enteredOtp = verificationCode;
                  }, // end onSubmit
                ),
                SizedBox(height: 30),
_canResend
  ? GestureDetector(
      onTap: () {
        // Call your resend OTP method here
        // _getOtp(); if you have one
        _startTimer();
      },
      child: Text(
        "Renvoyer le code",
        style: TextStyle(
          color: Color(0xFF009F5C),
          fontSize: 12,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
          decorationColor: Color(0xFF009F5C), // underline color
        ),
      ),
    )
  : Text(
      "Renvoyer dans 0:${_start.toString().padLeft(2, '0')}",
      style: TextStyle(
        color: Color(0xFF009F5C),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
            SizedBox(height:30,),
                    // Get started button
                    SizedBox(
                      width: isMobile ? screenSize.width * 0.8 : null,
                    child: ElevatedButton(
    onPressed: () async {
      if (!mounted) return;
  final phone = sharedPhoneNumber;//widget.phone ?? ""; // Replace with actual phone number if dynamic
  final otp = enteredOtp;
ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('phone : ${phone} and otp ${otp}')),
    );
  final success = await apiHandler.login(phone, otp);
  if (success) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ Connecté avec succès')),
    );
    widget.onNext2(); // Proceed to next page
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('❌ Code invalide ou expiré')),
    );
  }
},

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF3FAE2A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 25,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              isMobile ? 10 : 4,
                            ),
                          ),
                          minimumSize: isMobile
                              ? const Size(double.infinity, 50)
                              : null,
                        ),
                        child: const Row(
                        
        children:[

                       Expanded(
      child: Text(
                          'Confirmer',
                          style: TextStyle(
                            fontSize: 14,
                        fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),),
        ],),
                      ),

                    ),
                    const SizedBox(height: 10,), 
                  ],
                ),
                  ),
                ),
                );
     
  }
}









class Page3 extends StatefulWidget {
  final VoidCallback onNext2;
  // final String? phone;
  const Page3({super.key, required this.onNext2});
  @override
  _Page3State createState() => _Page3State();
  
}

class _Page3State extends State<Page3> {
  
  ApiHandler apiHandler = ApiHandler();
  String enteredOtp = "";

  Timer? _timer;
int _start = 60;
bool _canResend = false;


@override
void initState() {
  super.initState();
  // phoneController = TextEditingController();
  _startTimer();
}

void _startTimer() {
  setState(() {
    _canResend = false;
    _start = 60;
  });

  _timer?.cancel(); // Cancel previous timer if any

  _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
    if (_start == 0) {
      setState(() {
        _canResend = true;
        timer.cancel();
      });
    } else {
      setState(() {
        _start--;
      });
    }
  });
}


@override
void dispose() {
  _timer?.cancel();
  // phoneController.dispose();
  super.dispose();
}

  String? _serverOtp;
  String _message = '';

late List<TextEditingController?> controls;
int numberOfFields = 5;

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isMobile = screenSize.width <= 640;
    GlobalKey<FormState> formKey = GlobalKey();
    FocusNode focusNode = FocusNode();
    LayerLink layerLink = LayerLink();
    late List<TextStyle?> otpTextStyles;
  
  
  bool clearText = false;
 
  ThemeData theme = Theme.of(context);
    return  SingleChildScrollView(
            child: Container(
                width: isMobile ? screenSize.width * 1.5 : double.infinity,
                height: screenSize.height*0.65,
                padding: const EdgeInsets.fromLTRB(25, 55, 25, 15),
                decoration: const BoxDecoration(
                  
                  color: Colors.white, // rgba(0, 159, 92, 1)
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.elliptical(100, 50),
                    topRight: Radius.elliptical(100, 50),
                  ),
                  
                  ),
                  child: SingleChildScrollView(
                    child:Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Align(
                            alignment: Alignment.topCenter,
                            child: 
                            Lottie.asset(
        // "assets/animations/scene14.json",
        "assets/animations/splash.json",
          repeat: true,
          width: MediaQuery.of(context).size.width * 0.45,
          fit: BoxFit.fill,
      ),
                          ),
                    SizedBox(height:20,),
                    // "Not starting yet? Join us!" text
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
                          
                          TextSpan(text: 'Connectez-vous maintenant !'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Subtitle text
                    const Text(
                      'Saisissez le code de vérification à 5 chiffres envoyé à votre numéro de téléphone.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        height: 1.5,
                        color: Color(0xFF666666),
                      ),
                      textAlign: TextAlign.center,
                    ),
                      SizedBox(height:30,),
PinCodeTextField(
  length: 5,
  animationType: AnimationType.fade,
  keyboardType: TextInputType.number,
  autoFocus: true,
  textStyle: TextStyle(fontSize: 20, color: Colors.black),
  pinTheme: PinTheme(
    shape: PinCodeFieldShape.underline,
    borderRadius: BorderRadius.circular(5),
    fieldHeight: 50,
    fieldWidth: 40,
    activeFillColor: Colors.white,
    selectedColor: Colors.green,
    activeColor: Colors.green,
    inactiveColor: Colors.grey,
  ),
  animationDuration: const Duration(milliseconds: 200),
  onChanged: (value) {
    // Optional: handle changes
  },
  onCompleted: (value) {
    // OTP is complete
    enteredOtp = value;
  },
  appContext: context,
),
                SizedBox(height: 30),
_canResend
  ? GestureDetector(
      onTap: () {
        // Call your resend OTP method here
        // _getOtp(); if you have one
        _startTimer();
      },
      child: Text(
        "Renvoyer le code",
        style: TextStyle(
          color: Color(0xFF009F5C),
          fontSize: 12,
          fontWeight: FontWeight.bold,
          decoration: TextDecoration.underline,
          decorationColor: Color(0xFF009F5C), // underline color
        ),
      ),
    )
  : Text(
      "Renvoyer dans 0:${_start.toString().padLeft(2, '0')}",
      style: TextStyle(
        color: Color(0xFF009F5C),
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
            SizedBox(height:30,),
                    // Get started button
                    SizedBox(
                      width: isMobile ? screenSize.width * 0.8 : null,
                    child: ElevatedButton(
    onPressed: () async {
  final phone = sharedPhoneNumber;//widget.phone ?? ""; // Replace with actual phone number if dynamic
  final otp = enteredOtp;
ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('phone : ${phone} and otp ${otp}')),
    );
  final success = await apiHandler.login(phone, otp);
  if (success) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('✅ Connecté avec succès')),
    );
    widget.onNext2(); // Proceed to next page
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('❌ Code invalide ou expiré')),
    );
  }
},

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF3FAE2A),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                            horizontal: 25,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              isMobile ? 10 : 4,
                            ),
                          ),
                          minimumSize: isMobile
                              ? const Size(double.infinity, 50)
                              : null,
                        ),
                        child: const Row(
                        
        children:[

                       Expanded(
      child: Text(
                          'Confirmer',
                          style: TextStyle(
                            fontSize: 14,
                        fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),),
        ],),
                      ),

                    ),
                    const SizedBox(height: 10,), 
                  ],
                ),
                  ),
                ),
                );
     
  }
}




// import 'package:intl_phone_number_input/intl_phone_number_input.dart';
// import '../verif_otp_screen.dart';
// import 'package:intl_phone_field/intl_phone_field.dart';
// import 'otp_screen.dart';

// bool _isImageReady = false;  // Flag to track when the image should be displayed.
//   @override
//   void initState() {
//     super.initState();
//     _loadImageAfterDelay();  // Call the method to start the delay timer when the widget initializes.
//   }

 // This function will be called to simulate the delay and then display the image.
  // void _loadImageAfterDelay() {
  //   Timer(Duration(seconds: 3), () {
  //     // You can modify the delay time here (currently it's set to 5 seconds).
  //     setState(() {
  //       _isImageReady = true;  // Change state to show the image after 5 seconds.
  //     });
  //   });
  // }

  // _isImageReady
        //     ? 
        //             Image.asset("assets/images/man1.png",
        //             height: MediaQuery.of(context).size.height * 0.28,
        //             fit: BoxFit.contain,
        //           ):Image.asset("assets/images/man2.png",
        //             height: MediaQuery.of(context).size.height * 0.28,
        //             fit: BoxFit.contain),
      //               child: Lottie.asset(
      //   "assets/animations/scene7.json",
      //     repeat: true,
      //     height: MediaQuery.of(context).size.height * 0.28,
      //     fit: BoxFit.contain
      //     // width: 100,
      // // ),
      // ),

      // Lottie.asset(
  //       "assets/videos/vid1.mp4",
  //         repeat: true,
  //         // height: double.infinity,
  //         // width:double.infinity,
  //         height: MediaQuery.of(context).size.height * 0.33,
  //         width: MediaQuery.of(context).size.width,
  //         fit: BoxFit.fill,
  //         // width: 100,
  //     ),
  // Image.asset("assets/images/banner.jpg",
  //                   height: MediaQuery.of(context).size.height * 0.33,
  //                   width: MediaQuery.of(context).size.width,
  //                   fit: BoxFit.fill,
  //                 ),

     
  //   try{
  //     bool exists = await apiHandler.checkPhoneNumberExists(phoneController.value.toString());
  //     if(exists)
  //     {
  //       print("Phone number exists in DB");
  //     }
  //     else{
  //       print("Phone number does NOT exist in DB");
  //     }
  // return exists;
  //   }catch(e){
  //     print("API call failed : $e");
  //   }
  //   return false;


  // Future<void> _checkOtp() async {
  //   final phone = phoneController.value!.nsn;
  //   final otp = otpController.text;
  //   final isValid = await apiHandler.verifyOtp(phone, otp);
  //   setState(() {
  //     _message = isValid ? "✅ OTP Verified" : "❌ Invalid OTP";
  //   });
  // }



  // final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // final TextEditingController controller = TextEditingController();
  // String initialCountry = 'ALG';
  // PhoneNumber number = PhoneNumber(isoCode: 'ALG');

  // Page1({super.key, required this.onNext, required this.onClose});


  // TextSpan(
                          //   text: 'Join us!',
                          //   style: TextStyle(color: Colors.white),
                          // ),

                              //  SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                //     IntlPhoneField(
                  
                //   focusNode: focusNode,
                //   decoration: const InputDecoration(
                  
                //     labelText: 'Phone Number',
                //     border: OutlineInputBorder(
                //       borderSide: BorderSide(),
                //     ),
                //   ),
            
                //   languageCode: "en",
                //   onChanged: (phone) {
                //     print(phone.completeNumber);
                //   },
                //   onCountryChanged: (country) {
                   
                //   },
                // ),



                
  // User user = const User.empty();
  // PhoneNumber number = PhoneNumber(isoCode: IsoCode.DZ, nsn: '');
  // PhoneController phoneController = PhoneController(PhoneNumber(isoCode: IsoCode.DZ, nsn: ''),);
// @override
//   void dispose() {
//     phoneController.dispose();
//     super.dispose();
//   }
// class Page2 extends StatelessWidget {
//   final VoidCallback onNext2;

//   const Page2({super.key, required this.onNext2});

  // final otpController = TextEditingController();


  
  // Future<void> _getOtp() async {
  //   final phone = phoneController.value!.nsn;
  //   final otp = await apiHandler.sendOtp(phone);
  //   setState(() {
  //     _serverOtp = otp;
  //     _message = "OTP sent (for demo): $otp";
  //   });
  // }

  // Future<bool> _checkOtp() async {
  //   final phone = "+213661208668";
  //   final otp = otpController.text;
  //   final isValid = await apiHandler.verifyOtp(phone, otp);
  //   setState(() {
  //     _message = isValid ? "✅ OTP Verified" : "❌ Invalid OTP";
  //   });
  //   return isValid;
  // }


   //  SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                //     IntlPhoneField(
                  
                //   focusNode: focusNode,
                //   decoration: const InputDecoration(
                  
                //     labelText: 'Phone Number',
                //     border: OutlineInputBorder(
                //       borderSide: BorderSide(),
                //     ),
                //   ),
            
                //   languageCode: "en",
                //   onChanged: (phone) {
                //     print(phone.completeNumber);
                //   },
                //   onCountryChanged: (country) {
                   
                //   },
                // ),
              //   Form(
              //   key: formKey,
              //   child: Padding(
              //     padding: const EdgeInsets.symmetric(
              //       vertical: 8.0,
              //       horizontal: 30,
              //     ),
              //     child: PinCodeTextField(
              //       appContext: context,
              //       pastedTextStyle: TextStyle(
              //         color: Colors.green.shade600,
              //         fontWeight: FontWeight.bold,
              //       ),
              //       length: 6,
              //       obscureText: true,
              //       obscuringCharacter: '*',
              //       obscuringWidget: const FlutterLogo(
              //         size: 24,
              //       ),
              //       blinkWhenObscuring: true,
              //       animationType: AnimationType.fade,
              //       validator: (v) {
              //         if (v!.length < 3) {
              //           return "I'm from validator";
              //         } else {
              //           return null;
              //         }
              //       },
              //       pinTheme: PinTheme(
              //         shape: PinCodeFieldShape.box,
              //         borderRadius: BorderRadius.circular(5),
              //         fieldHeight: 50,
              //         fieldWidth: 40,
              //         activeFillColor: Colors.white,
              //       ),
              //       cursorColor: Colors.black,
              //       animationDuration: const Duration(milliseconds: 300),
              //       enableActiveFill: true,
              //       errorAnimationController: errorController,
              //       controller: textEditingController,
              //       keyboardType: TextInputType.number,
              //       boxShadows: const [
              //         BoxShadow(
              //           offset: Offset(0, 1),
              //           color: Colors.black12,
              //           blurRadius: 10,
              //         )
              //       ],
              //       onCompleted: (v) {
              //         debugPrint("Completed");
              //       },
              //       // onTap: () {
              //       //   print("Pressed");
              //       // },
              //       onChanged: (value) {
              //         debugPrint(value);
              //         setState(() {
              //           currentText = value;
              //         });
              //       },
              //       beforeTextPaste: (text) {
              //         debugPrint("Allowing to paste $text");
              //         //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
              //         //but you can show anything you want here, like your pop up saying wrong paste format or etc
              //         return true;
              //       },
              //     ),
              //   ),
              // ),

                //      SizedBox(height:20,),
            // const Center(
            //   child: Text(
            //     "Vous n'avez pas reçu le code ?",
                
            //     style: TextStyle(
            //       color:Color(0xFF009F5C),
            //       fontSize: 12,
            //     )
            //   ),
            // ),
// InternationalPhoneNumberInput(
//               onInputChanged: (PhoneNumber number) {
//                 print(number.phoneNumber);
//               },
//               onInputValidated: (bool value) {
//                 print(value);
//               },
//               selectorConfig: SelectorConfig(
//                 selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
//                 useBottomSheetSafeArea: true,
//               ),
//               ignoreBlank: false,
//               autoValidateMode: AutovalidateMode.disabled,
//               selectorTextStyle: TextStyle(color: Colors.black),
//               initialValue: number,
//               textFieldController: controller,
//               formatInput: true,
//               keyboardType:
//                   TextInputType.numberWithOptions(signed: true, decimal: true),
//               inputBorder: OutlineInputBorder(),
//               onSaved: (PhoneNumber number) {
//                 print('On Saved: $number');
//               },
//             ),


// InternationalPhoneNumberInput(
//               onInputChanged: (PhoneNumber number) {
//                 print(number.phoneNumber);
//               },
//               onInputValidated: (bool value) {
//                 print(value);
//               },
//               selectorConfig: SelectorConfig(
//                 selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
//                 useBottomSheetSafeArea: true,
//               ),
//               ignoreBlank: false,
//               autoValidateMode: AutovalidateMode.disabled,
//               selectorTextStyle: TextStyle(color: Colors.black),
//               initialValue: number,
//               textFieldController: controller,
//               formatInput: true,
//               keyboardType:
//                   TextInputType.numberWithOptions(signed: true, decimal: true),
//               inputBorder: OutlineInputBorder(),
//               onSaved: (PhoneNumber number) {
//                 print('On Saved: $number');
//               },
//             ),