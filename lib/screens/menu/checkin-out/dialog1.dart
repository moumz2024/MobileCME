import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/checkin-out/checkin.dart';
import 'package:prospectra/screens/menu/timer/floatTimer.dart' show FloatingTimerController;
import 'package:giffy_dialog/giffy_dialog.dart';

final ValueNotifier<Color> buttonColorNotifier1 = ValueNotifier<Color>(Colors.grey.shade300);
final ValueNotifier<Color> buttonColorNotifier2 = ValueNotifier<Color>(Colors.grey.shade700);

void showCheckInDialog(BuildContext context, bool desactivate)  {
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
//       await Future.delayed(const Duration(milliseconds: 300)); // Keep it short for snappier feel
//     } finally {
//       // Ensure the loading dialog closes
//       Navigator.of(context, rootNavigator: true).pop();
//     }
  showDialog(
    context: context,
    builder: (_) => _CheckInDialog(desactivate: desactivate),
  );
}

class _CheckInDialog extends StatefulWidget {
final bool desactivate;

  const _CheckInDialog({Key? key, required this.desactivate}) : super(key: key);



  @override
  State<_CheckInDialog> createState() => _CheckInDialogState();
}

class _CheckInDialogState extends State<_CheckInDialog> {
  bool showForm = false;
   late bool desactivate;
   LottieComposition? _preloadedLottie;

  @override
  void initState() {
    super.initState();
    _preloadLottie();
    desactivate = widget.desactivate;
    if (!FloatingTimerController().isRunning) {
      setState(() {
        desactivate = false;
      });
    }
  }
  Future<void> _preloadLottie() async {
    final asset = AssetLottie('assets/animations/rocket2.json');
    final composition = await asset.load(); // <-- This loads it into memory
    setState(() {
      _preloadedLottie = composition;
    });
  }

  String? selectedVisiteType;
  String? selectedProspect;
  bool isProspectUnknown = false;
  final emailController = TextEditingController();

  final List<String> visiteTypes = ['Planifiée', 'Non planifiée'];
  final List<String> prospects = ['Prospect 1', 'Prospect 2', 'Prospect 3'];

// @override
//   void initState() {
//     super.initState();
//     FloatingTimerController().isRunningNotifier.addListener(() {
//       final isRunning = FloatingTimerController().isRunningNotifier.value;
//       print("Timer running state changed: $isRunning");
//       // Optional: update UI or state based on this
//       if (isRunning) {
//         setState(() => showForm = false); // auto-hide form if timer starts
//       }
//     });
//   }


  @override
  Widget build(BuildContext context) {
    return 
    GiffyDialog.lottie(
        shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
       Lottie.asset(
        "assets/animations/checkin.json",
        fit: BoxFit.cover,
      ),
      backgroundColor: Colors.white,
      title: const Text(
        'Check-In Required',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 22.0, fontWeight: FontWeight.w600),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Annuler', style: TextStyle(color: Color(0xFF3FAE2A))),
        ),
        if (!showForm)
        ValueListenableBuilder<Color>(
        valueListenable: buttonColorNotifier1,
        builder: (context, color1, _) {
          return ValueListenableBuilder<Color>(
      valueListenable: buttonColorNotifier2,
      builder: (context, color2, _) {
         return ElevatedButton(
            
            onPressed: () {
  if (FloatingTimerController().isRunning) {
    // Timer is running → hide the form
   
    setState(() { showForm = false; desactivate=true;});
    
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      backgroundColor: Colors.red,
      content: Text("You have to check-out first !"),
      duration: Duration(seconds: 5),
    ),
  );
      
  } else {
    
              setState(() { showForm = true; desactivate=false;});
    // Timer is NOT running → show confirmation dialog
    // showDialog(
    //   context: context,
    //   builder: (context) => AlertDialog(
    //     title: Text("Confirmation"),
    //     content: Text("Do you want to proceed?"),
    //     actions: [
    //       TextButton(
    //         onPressed: () => Navigator.of(context).pop(),
    //         child: Text("Cancel"),
    //       ),
    //       ElevatedButton(
    //         onPressed: () {
    //           Navigator.of(context).pop();
    //           setState(() => showForm = true);
    //         },
    //         child: Text("OK"),
    //       ),
    //     ],
    //   ),
    // );
  }
},

            // onPressed: () { 
  //              if (FloatingTimerController().isRunningNotifier.value) {
  //   // Timer is running → hide the form
    
  //   setState(() => showForm = false);
  //   Navigator.of(context).pop();
  // } else {
  //   // Timer NOT running → show confirmation dialog first
  //   setState(() => showForm = true);
  //   ScaffoldMessenger.of(context).showSnackBar(
  //   SnackBar(
  //     content: Text("not working !"),
  //     duration: Duration(seconds: 5),
  //   ),
  // );

    // showDialog(
    //   context: context,
    //   builder: (context) => AlertDialog(
    //     title: Text("Confirmation"),
    //     content: Text("Do you want to proceed?"),
    //     actions: [
    //       TextButton(
    //         onPressed: () => Navigator.of(context).pop(), // close dialog
    //         child: Text("Cancel"),
    //       ),
    //       ElevatedButton(
    //         onPressed: () {
    //           Navigator.of(context).pop();
    //           setState(() => showForm = true);
    //         },
    //         child: Text("OK"),
    //       ),
    //     ],
    //   ),
    // );
  // }
              // setState(() => showForm = true);
              // },
              style:ButtonStyle(backgroundColor: MaterialStateProperty.all(desactivate ? color1:Colors.green.shade50)),
            child: Text('Check-In', style: TextStyle(color: desactivate ? color2:Color(0xFF3FAE2A))),
          );
      });
        })
        else
          ElevatedButton(
            style:ButtonStyle(backgroundColor: MaterialStateProperty.all(Colors.green.shade50)),
            onPressed: () {
              // You can now handle form data here
              print("Visite Type: $selectedVisiteType");
              print("Prospect: $selectedProspect");
              print("Inconnu: $isProspectUnknown");
              if (isProspectUnknown) {
                print("Email: ${emailController.text}");
              }

              Navigator.of(context).pop(); // Close dialog
                 Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckInPage(),
      ),
    );
            },
            child: const Text('Valider', style: TextStyle(color: Color(0xFF3FAE2A))),
          ),
      ],
      content: Theme(
    data: Theme.of(context).copyWith(
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.green.shade50,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.green),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.green, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        labelStyle: TextStyle(color: Colors.green),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: InputDecorationTheme(
          labelStyle: TextStyle(color: Colors.green),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.all(Colors.green),
      ),
    ),
      
      child: StatefulBuilder(
    builder: (context, setState) {
      return Padding(
        padding: MediaQuery.of(context).viewInsets, // adjusts for keyboard
        child: SingleChildScrollView(
      child:showForm
    ? Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField2<String>(
            decoration: const InputDecoration(labelText: 'Type de visite'),
            value: selectedVisiteType,
            items: visiteTypes
                .map((type) => DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    ))
                .toList(),
            onChanged: (value) => setState(() => selectedVisiteType = value),
          ),
          const SizedBox(height: 12),

          // Only show the dropdown if the prospect is known
          if (!isProspectUnknown)
            DropdownButtonFormField2<String>(
              decoration: const InputDecoration(labelText: 'Prospect'),
              value: selectedProspect,
              items: prospects
                  .map((p) => DropdownMenuItem(
                        value: p,
                        child: Text(p),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => selectedProspect = value),
            ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment : MainAxisAlignment.start,
            children: [
              Checkbox(
                value: isProspectUnknown,
                onChanged: (value) => setState(() => isProspectUnknown = value!),
                fillColor: MaterialStateProperty.resolveWith<Color>((states)
                 {
    if (states.contains(MaterialState.selected)) {
      return Colors.green; // ✅ Green when checked
    }
    return Colors.transparent; // Optional: color when unchecked
  }),
              ),
              const Text("Prospect inconnu"),
            ],
          ),

          // Show email field only if unknown is checked
          if (isProspectUnknown)
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email du prospect",
              ),
            ),
        ],
      )
    : const Text(
        'Veuillez confirmer votre présence en cliquant sur "Check-In".',
        textAlign: TextAlign.center,
      ),

        )
      );
    }
      )
      )
    );
  }
}
