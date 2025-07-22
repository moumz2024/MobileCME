// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:flutter/services.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;



// class ComposeEmailScreen extends StatelessWidget {
//   final String email;
//   // final TextEditingController emailController = TextEditingController();
//   final TextEditingController subjectController = TextEditingController();
//   final TextEditingController bodyController = TextEditingController();

//   ComposeEmailScreen({super.key, required this.email});

// Future<void> openWebsite(BuildContext context,String url) async {
//   if (!url.startsWith('http')) {
//     url = 'https://$url';
//   }

//   final Uri websiteUri = Uri.parse(url);

//   if (await launchUrl(websiteUri, mode: LaunchMode.externalApplication)) {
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


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color(0xFFF8F9FB),
//         automaticallyImplyLeading: false, // <- disables leading icon
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.attach_file, color: Color.fromRGBO(66, 66, 66, 1)),
//             onPressed: () {},
//           ),
//           IconButton(
//   icon: const Icon(Icons.send, color: Color.fromRGBO(66, 66, 66, 1)),
//   onPressed: () async {
//     final subject = subjectController.text.trim();
//     final body = bodyController.text.trim();

//     if (subject.isEmpty || body.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Veuillez remplir l’objet et le message")),
//       );
//       return;
//     }

//     final uri = Uri.parse("http://192.168.1.100:5000/api/mail/send"); // remplace par ton IP/port

//     final response = await http.post(
//       uri,
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({
//         "to": email,
//         "subject": subject,
//         "body": body,
//       }),
//     );

//     if (response.statusCode == 200) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Email envoyé avec succès")),
//       );
//     } else {
//       final errorMsg = jsonDecode(response.body)['message'];
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Erreur : $errorMsg")),
//       );
//     }
//   },
// )

// //           IconButton(
// //   icon: const Icon(Icons.send, color: Color.fromRGBO(66, 66, 66, 1)),
// //   onPressed: () async {
// //     final subject = subjectController.text.trim();
// //     final body = bodyController.text.trim();
// //     final fullMessage = 'Objet : $subject\n\n$body';

// //     // ✅ Copy to clipboard
// //     await Clipboard.setData(ClipboardData(text: fullMessage));

// //     // ✅ Show feedback
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       const SnackBar(content: Text("Message copié. Ouverture du Webmail...")),
// //     );

// //     // ✅ Open the Mobilis mail website
// //     final Uri webmailUri = Uri.parse('https://mail.mobilis.dz');
// //     if (await launchUrl(webmailUri, mode: LaunchMode.externalApplication)) {
// //       ScaffoldMessenger.of(context).hideCurrentSnackBar();
// //               ScaffoldMessenger.of(context).showSnackBar(
// //                 const SnackBar(content: Text('Ouverture du Webmail...')),
// //               );
// //     } else {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(content: Text("Impossible d’ouvrir le Webmail")),
// //       );
// //     }
// //   },
// // ),


//           // IconButton(
//           //   icon: const Icon(Icons.send, color: Color.fromRGBO(66, 66, 66, 1)),
//           //   onPressed: () {},
//           // ),
//           // IconButton(
//           //   icon: const Icon(Icons.more_vert, color: Color.fromRGBO(66, 66, 66, 1)),
//           //   onPressed: () {},
//           // ),
//           PopupMenuButton<String>(
//             color: Colors.grey.shade100,
//   icon: const Icon(Icons.more_vert, color: Color.fromRGBO(66, 66, 66, 1)),
//   onSelected: (String value) {
//     // Handle selection
//     print("Selected: $value");
//   },
//   itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
//     PopupMenuItem<String>(
//       value: 'Envoi depuis compte outlook',
//       child: const Text('Ouvrir Webmail Mobilis'),
//       onTap: () {
//         openWebsite(context,"mail.mobilis.dz");
//       },
//     ),
//     const PopupMenuItem<String>(
//       value: 'Supprimer',
//       child: Text('Supprimer'),
//     ),
//   ],
// ),
//         ],
//       ),
//       backgroundColor: Color(0xFFF8F9FB),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 25),
//         child: Column(
//           children: [
//             Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//             child:_composeRow("De", "user-prospectra@mobilis.dz", showArrow: true),
//             ),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1),),
//             Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//             child:
//             _composeRow("À", email, showArrow: true),
//             ),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1),),
//             Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//             child:
//             // Subject
//             _composeRow("Objet", "", controller: subjectController, isSubject: true),
//             ),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1),),
//             Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//             child:
//             Expanded(
//               child: TextField(
//                 maxLines: null,
//                 controller: bodyController, // <-- NEW
//                 decoration: const InputDecoration(
//                   hintText: "Rédigez votre message",
//                   hintStyle: TextStyle(color: Color.fromRGBO(97, 97, 97, 1),),
//                   border: InputBorder.none,
//                 ),
//               ),
//             ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

// Widget _composeRow(String label, String value,
//     {bool showArrow = false, bool isSubject = false, TextEditingController? controller}) {
//   return Row(
//     crossAxisAlignment: CrossAxisAlignment.center,
//     children: [
//       SizedBox(
//         width: 50,
//         child: Text(label, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
//       ),
//       const SizedBox(width: 8),
//       Expanded(
//         child: TextField(
//           style: TextStyle(fontSize: 14),
//           controller: controller ?? TextEditingController(text: value),
//           decoration: const InputDecoration(
//             isDense: true,
//             border: InputBorder.none,
//           ),
//         ),
//       ),
//       if (label == "Objet")
//         const Icon(Icons.lock_outline, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
//       if (showArrow)
//         const Icon(Icons.arrow_drop_down_outlined, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
//     ],
//   );
// }


//   // Widget _composeRow(String label, String value,
//   //     {bool showArrow = false, bool isSubject = false}) {
//   //   return Row(
//   //     crossAxisAlignment: CrossAxisAlignment.center,
//   //     children: [
//   //       SizedBox(width: 50, child: Text(label, style: TextStyle(fontSize: 16, color: Colors.grey.shade700,))),
//   //       const SizedBox(width: 8),
//   //       Expanded(
//   //         child: TextField(
//   //           style: TextStyle(fontSize: 14),
//   //           controller: TextEditingController(text: value),
//   //           decoration: const InputDecoration(
//   //             isDense: true,
//   //             border: InputBorder.none,
//   //           ),
//   //         ),
//   //       ),
//   //       if (label == "Objet")
//   //         const Icon(Icons.lock_outline, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
//   //       if (showArrow)
//   //         const Icon(Icons.arrow_drop_down_outlined, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
//   //     ],
//   //   );
//   // }
// }


// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter/services.dart';
// import 'package:url_launcher/url_launcher.dart';

// class ComposeEmailScreen extends StatefulWidget {
//   final String email;
//   const ComposeEmailScreen({super.key, required this.email});

//   @override
//   State<ComposeEmailScreen> createState() => _ComposeEmailScreenState();
// }

// class _ComposeEmailScreenState extends State<ComposeEmailScreen> {
//   // final email = this.email;
//   final TextEditingController mailController = TextEditingController();
//   final TextEditingController subjectController = TextEditingController();
//   final TextEditingController bodyController = TextEditingController();
//   bool isLoading = false;
// @override
// void initState() {
//   super.initState();
//   mailController.text = widget.email; // 👈 initialize with widget.email
// }
//   Future<void> sendEmail() async {
//     final mail = mailController.text.trim();
//     final subject = subjectController.text.trim();
//     final body = bodyController.text.trim();

//     if (subject.isEmpty || body.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Veuillez remplir l’objet et le message.")),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     final uri = Uri.parse("https://snake-moving-dory.ngrok-free.app/api/Mail/send"); // 🔁 à adapter

//     try {
//       final response = await http.post(
//         uri,
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({
//           "to": mail,
//           "subject": subject,
//           "body": body,
//         }),
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("✅ Email envoyé avec succès.")),
//         );
//         Navigator.of(context).pop(); // 🔁 Retour à la page précédente
//       } else {
//         final errorMsg = jsonDecode(response.body)['message'];
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("❌ Erreur : $errorMsg")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("❌ Exception : $e")),
//       );
//     }

//     setState(() => isLoading = false);
//   }

//   Future<void> openWebsite(BuildContext context, String url) async {
//     if (!url.startsWith('http')) url = 'https://$url';
//     final Uri websiteUri = Uri.parse(url);
//     if (!await launchUrl(websiteUri, mode: LaunchMode.externalApplication)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Impossible d’ouvrir le site")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF8F9FB),
//         automaticallyImplyLeading: false,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.attach_file, color: Color.fromRGBO(66, 66, 66, 1)),
//             onPressed: () {},
//           ),
//           IconButton(
//             icon: isLoading
//                 ? const SizedBox(
//                     width: 24,
//                     height: 24,
//                     child: CircularProgressIndicator(strokeWidth: 2),
//                   )
//                 : const Icon(Icons.send, color: Color.fromRGBO(66, 66, 66, 1)),
//             onPressed: isLoading ? null : sendEmail,
//           ),
//           PopupMenuButton<String>(
//             color: Colors.grey.shade100,
//             icon: const Icon(Icons.more_vert, color: Color.fromRGBO(66, 66, 66, 1)),
//             onSelected: (String value) {},
//             itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
//               PopupMenuItem<String>(
//                 value: 'webmail',
//                 child: const Text('Ouvrir Webmail Mobilis'),
//                 onTap: () => openWebsite(context, "mail.mobilis.dz"),
//               ),
//               const PopupMenuItem<String>(
//                 value: 'delete',
//                 child: Text('Supprimer'),
//               ),
//             ],
//           ),
//         ],
//       ),
//       backgroundColor: const Color(0xFFF8F9FB),
//       body: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 25),
//         child: Column(
//           children: [
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: _composeRow("De", "testprospectra@gmail.com", showArrow: true),
//             ),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: _composeRow("À", widget.email,controller: mailController, showArrow: true),
//             ),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: _composeRow("Objet", "", controller: subjectController, isSubject: true),
//             ),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Expanded(
//                 child: TextField(
//                   maxLines: null,
//                   controller: bodyController,
//                   decoration: const InputDecoration(
//                     hintText: "Rédigez votre message",
//                     hintStyle: TextStyle(color: Color.fromRGBO(97, 97, 97, 1)),
//                     border: InputBorder.none,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _composeRow(
//     String label,
//     String value, {
//     bool showArrow = false,
//     bool isSubject = false,
//     TextEditingController? controller,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         SizedBox(
//           width: 50,
//           child: Text(label, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: TextField(
//             style: const TextStyle(fontSize: 14),
//             controller: controller ?? TextEditingController(text: value),
//             decoration: const InputDecoration(
//               isDense: true,
//               border: InputBorder.none,
//             ),
//           ),
//         ),
//         if (label == "Objet")
//           const Icon(Icons.lock_outline, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
//         if (showArrow)
//           const Icon(Icons.arrow_drop_down_outlined, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
//       ],
//     );
//   }
// }


// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter/services.dart';
// import 'package:url_launcher/url_launcher.dart';

// class ComposeEmailScreen extends StatefulWidget {
//   final String email;
//   const ComposeEmailScreen({super.key, required this.email});

//   @override
//   State<ComposeEmailScreen> createState() => _ComposeEmailScreenState();
// }

// class _ComposeEmailScreenState extends State<ComposeEmailScreen> {
//   final TextEditingController mailController = TextEditingController();
//   final TextEditingController subjectController = TextEditingController();
//   final TextEditingController bodyController = TextEditingController();
//   bool isLoading = false;

//   @override
//   void initState() {
//     super.initState();
//     mailController.text = widget.email;
//   }

//   Future<void> sendEmail() async {
//     final mail = mailController.text.trim();
//     final subject = subjectController.text.trim();
//     final body = bodyController.text.trim();

//     if (subject.isEmpty || body.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Veuillez remplir l’objet et le message.")),
//       );
//       return;
//     }

//     setState(() => isLoading = true);

//     final uri = Uri.parse("https://snake-moving-dory.ngrok-free.app/api/Mail/send");

//     try {
//       final response = await http.post(
//         uri,
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({"to": mail, "subject": subject, "body": body}),
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("✅ Email envoyé avec succès.")),
//         );
//         Navigator.of(context).pop();
//       } else {
//         final errorMsg = jsonDecode(response.body)['message'];
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("❌ Erreur : $errorMsg")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("❌ Exception : $e")),
//       );
//     }

//     setState(() => isLoading = false);
//   }

//   Future<void> openWebsite(String url) async {
//     if (!url.startsWith('http')) url = 'https://$url';
//     final Uri websiteUri = Uri.parse(url);
//     if (!await launchUrl(websiteUri, mode: LaunchMode.externalApplication)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Impossible d’ouvrir le site")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF8F9FB),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFFF8F9FB),
//         automaticallyImplyLeading: false,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.attach_file, color: Color.fromRGBO(66, 66, 66, 1)),
//             onPressed: () {},
//           ),
//           IconButton(
//             icon: isLoading
//                 ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
//                 : const Icon(Icons.send, color: Color.fromRGBO(66, 66, 66, 1)),
//             onPressed: isLoading ? null : sendEmail,
//           ),
//           PopupMenuButton<String>(
//             color: Colors.grey.shade100,
//             icon: const Icon(Icons.more_vert, color: Color.fromRGBO(66, 66, 66, 1)),
//             onSelected: (String value) {
//               if (value == 'webmail') openWebsite("mail.mobilis.dz");
//             },
//             itemBuilder: (BuildContext context) => [
//               const PopupMenuItem<String>(
//                 value: 'webmail',
//                 child: Text('Ouvrir Webmail Mobilis'),
//               ),
//               const PopupMenuItem<String>(
//                 value: 'delete',
//                 child: Text('Supprimer'),
//               ),
//             ],
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _composeRow("De", "testprospectra@gmail.com", readOnly: true),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
//             _composeRow("À", widget.email, controller: mailController),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
//             _composeRow("Objet", "", controller: subjectController),
//             const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
//             const SizedBox(height: 10),
//             TextField(
//               controller: bodyController,
//               maxLines: null,
//               minLines: 10,
//               decoration: const InputDecoration(
//                 hintText: "Rédigez votre message",
//                 hintStyle: TextStyle(color: Color.fromRGBO(97, 97, 97, 1)),
//                 border: InputBorder.none,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _composeRow(
//     String label,
//     String value, {
//     TextEditingController? controller,
//     bool readOnly = false,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         SizedBox(
//           width: 50,
//           child: Text(label, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: TextField(
//             controller: controller ?? TextEditingController(text: value),
//             readOnly: readOnly,
//             style: const TextStyle(fontSize: 14),
//             decoration: const InputDecoration(
//               isDense: true,
//               border: InputBorder.none,
//             ),
//           ),
//         ),
//         if (label == "Objet")
//           const Icon(Icons.lock_outline, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
//         const Icon(Icons.arrow_drop_down_outlined, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
//       ],
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class ComposeEmailScreen extends StatefulWidget {
  final String email;
  const ComposeEmailScreen({super.key, required this.email});

  @override
  State<ComposeEmailScreen> createState() => _ComposeEmailScreenState();
}

class _ComposeEmailScreenState extends State<ComposeEmailScreen> {
  final TextEditingController mailController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();

  bool isLoading = false;
  bool isReady = false;

  @override
  void initState() {
    super.initState();
    mailController.text = widget.email;

    // // Delay UI build after frame to allow smoother navigation
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   setState(() {
    //     isReady = true;
    //   });
    // });
    // Simulate a short delay for pre-loading or setup
  Future.delayed(const Duration(milliseconds: 500), () {
    if (mounted) {
      setState(() {
        isReady = true;
      });
    }
  });
  }

  Future<void> sendEmail() async {
    final mail = mailController.text.trim();
    final subject = subjectController.text.trim();
    final body = bodyController.text.trim();

    if (subject.isEmpty || body.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez remplir l’objet et le message.")),
      );
      return;
    }

    setState(() => isLoading = true);

    final uri = Uri.parse("https://snake-moving-dory.ngrok-free.app/api/Mail/send");

    try {
      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({"to": mail, "subject": subject, "body": body}),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ Email envoyé avec succès.")),
        );
        Navigator.of(context).pop();
      } else {
        final errorMsg = jsonDecode(response.body)['message'];
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Erreur : $errorMsg")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Exception : $e")),
      );
    }

    setState(() => isLoading = false);
  }

  Future<void> openWebsite(String url) async {
    if (!url.startsWith('http')) url = 'https://$url';
    final Uri websiteUri = Uri.parse(url);
    if (!await launchUrl(websiteUri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Impossible d’ouvrir le site")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!isReady) {
    // Show fullscreen white loader with no AppBar
    return const Scaffold(
      backgroundColor:  Color(0xFFF8F9FB),
      body: Center(child: CircularProgressIndicator(color: Colors.green,)),
    );
  }
    return 
    // WillPopScope(
    // onWillPop: () async => isReady, // block back button if not ready
    // child: 
    Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FB),
        automaticallyImplyLeading: false,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.attach_file, color: Color.fromRGBO(66, 66, 66, 1)),
            onPressed: () {},
          ),
          IconButton(
            icon: isLoading
                ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.send, color: Color.fromRGBO(66, 66, 66, 1)),
            onPressed: isLoading ? null : sendEmail,
          ),
          if (isReady)
            PopupMenuButton<String>(
              color: Colors.grey.shade100,
              icon: const Icon(Icons.more_vert, color: Color.fromRGBO(66, 66, 66, 1)),
              onSelected: (String value) {
                if (value == 'webmail') openWebsite("mail.mobilis.dz");
              },
              itemBuilder: (BuildContext context) => [
                const PopupMenuItem<String>(
                  value: 'webmail',
                  child: Text('Ouvrir Webmail Mobilis'),
                ),
                const PopupMenuItem<String>(
                  value: 'delete',
                  child: Text('Supprimer'),
                ),
              ],
            ),
        ],
      ),
       body: _buildFullBody(),
    //   body: isReady
    // ? _buildFullBody()
    // : Container(
    //     color: const Color(0xFFF8F9FB),
    //     child: const Center(child: CircularProgressIndicator()),
    //   ),
      // isReady
      //     ? _buildFullBody()
      //     : const Center(child: CircularProgressIndicator()),
    // ),
    );
  }

  Widget _buildFullBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _composeRow("De", "testprospectra@gmail.com", readOnly: true),
          const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
          _composeRow("À", widget.email, controller: mailController),
          const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
          _composeRow("Objet", "", controller: subjectController),
          const Divider(color: Color.fromRGBO(238, 238, 238, 1)),
          const SizedBox(height: 10),
          TextField(
            controller: bodyController,
            maxLines: null,
            minLines: 10,
            decoration: const InputDecoration(
              hintText: "Rédigez votre message",
              hintStyle: TextStyle(color: Color.fromRGBO(97, 97, 97, 1)),
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }

  Widget _composeRow(
    String label,
    String value, {
    TextEditingController? controller,
    bool readOnly = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 50,
          child: Text(label, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: TextField(
            controller: controller ?? TextEditingController(text: value),
            readOnly: readOnly,
            style: const TextStyle(fontSize: 14),
            decoration: const InputDecoration(
              isDense: true,
              border: InputBorder.none,
            ),
          ),
        ),
        if (label == "Objet")
          const Icon(Icons.lock_outline, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
        const Icon(Icons.arrow_drop_down_outlined, size: 20, color: Color.fromRGBO(66, 66, 66, 1)),
      ],
    );
  }
}
