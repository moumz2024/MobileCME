// // import 'dart:io';
// // import 'package:flutter/material.dart';
// // import 'package:image_picker/image_picker.dart';
// // import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
// // import 'package:mrz_parser/mrz_parser.dart';

// // class MrzScannerPage extends StatefulWidget {
// //   const MrzScannerPage({Key? key}) : super(key: key);

// //   @override
// //   State<MrzScannerPage> createState() => _MrzScannerPageState();
// // }

// // class _MrzScannerPageState extends State<MrzScannerPage> {
// //   File? _imageFile;
// //   MRZResult? _result;
// //   String? _error;
// //   String? _rawMrz;

// //   Future<void> _scanImage(ImageSource source) async {
// //     final picked = await ImagePicker().pickImage(source: source);
// //     if (picked == null) return;

// //     setState(() {
// //       _imageFile = File(picked.path);
// //       _result = null;
// //       _error = null;
// //       _rawMrz = null;
// //     });

// //     final inputImage = InputImage.fromFilePath(picked.path);
// //     final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
// //     final visionText = await recognizer.processImage(inputImage);

// //     // Extract lines and clean
// //     final lines = visionText.text
// //         .split('\n')
// //         .map((line) => line.replaceAll(' ', '').trim())
// //         .where((line) => line.length >= 25 && line.length <= 35) // TD1 lines are ~30 chars
// //         .toList();

// //     // Look for 3 consecutive valid lines (TD1)
// //     for (int i = 0; i <= lines.length - 3; i++) {
// //       final slice = lines.sublist(i, i + 3);
// //       final parsed = MRZParser.tryParse(slice);
// //       if (parsed != null) {
// //         setState(() {
// //           _result = parsed;
// //           _rawMrz = slice.join('\n');
// //         });
// //         return;
// //       }
// //     }

// //     setState(() {
// //       _error = 'MRZ TD1 (3 lignes) non détectée ou invalide.';
// //     });
// //   }

// //   Widget _buildInfo() {
// //     if (_result != null) {
// //       final r = _result!;
// //       return Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Text("Type          : ${r.documentType}"),
// //           Text("Pays          : ${r.countryCode}"),
// //           Text("Nom           : ${r.surnames}"),
// //           Text("Prénoms       : ${r.givenNames}"),
// //           Text("N° Document   : ${r.documentNumber}"),
// //           Text("Nationalité   : ${r.nationalityCountryCode}"),
// //           Text("Naissance     : ${r.birthDate.toLocal().toString().split(' ')[0]}"),
// //           Text("Expiration    : ${r.expiryDate.toLocal().toString().split(' ')[0]}"),
// //           Text("Sexe          : ${r.sex.name}"),
// //         ],
// //       );
// //     } else if (_error != null) {
// //       return Text(_error!, style: const TextStyle(color: Colors.red));
// //     } else if (_rawMrz != null) {
// //       return Text("MRZ détectée :\n$_rawMrz");
// //     }
// //     return const Text("Aucune donnée MRZ détectée.");
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: const Text("Scanner CNI Algérienne (MRZ)")),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(children: [
// //           if (_imageFile != null) Image.file(_imageFile!, height: 200),
// //           const SizedBox(height: 16),
// //           Row(
// //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// //             children: [
// //               ElevatedButton.icon(
// //                 icon: const Icon(Icons.camera),
// //                 label: const Text("Caméra"),
// //                 onPressed: () => _scanImage(ImageSource.camera),
// //               ),
// //               ElevatedButton.icon(
// //                 icon: const Icon(Icons.photo_library),
// //                 label: const Text("Galerie"),
// //                 onPressed: () => _scanImage(ImageSource.gallery),
// //               ),
// //             ],
// //           ),
// //           const SizedBox(height: 20),
// //           Expanded(child: SingleChildScrollView(child: _buildInfo())),
// //         ]),
// //       ),
// //     );
// //   }
// // }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_initicon/flutter_initicon.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
// import './mrz_utils.dart';
// import 'mrz_result_card.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:image/image.dart' as img;

// class MrzScannerPage extends StatefulWidget {
//   const MrzScannerPage({super.key});

//   @override
//   State<MrzScannerPage> createState() => _MrzScannerPageState();
// }

// class _MrzScannerPageState extends State<MrzScannerPage> {
//   File? _image;
//   MrzDataWrapper? _mrzData;
//   String? _error;

// //   Future<void> _getImage(ImageSource source) async {
// //   final picked = await ImagePicker().pickImage(source: source);
// //   if (picked == null) return;

// //   setState(() {
// //     _image = File(picked.path);
// //     _error = null;
// //     _mrzData = null;
// //   });

// //   // Start OCR immediately
// //   final inputImage = InputImage.fromFilePath(picked.path);
// //   // final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
// //   final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
// //   final recognizedText = await recognizer.processImage(inputImage);

// //   print("==== TEXTE OCR ==== ");
// // print(recognizedText.text);


// //   // Auto-detect MRZ zone
// //   final parsed = MrzUtils.extractAndParseMrz(recognizedText.text);

// //   setState(() {
// //     if (parsed == null) {
// //       _error = "❌ Aucun MRZ détecté.";
// //     } else {
// //       _mrzData = parsed;
// //     }
// //   });
// // }




// Future<void> _getImage(ImageSource source) async {
//   final picked = await ImagePicker().pickImage(source: source);
//   if (picked == null) return;

//   // Ouvre le cropper
//   final croppedFile = await ImageCropper().cropImage(
//     sourcePath: picked.path,
//     aspectRatio: const CropAspectRatio(ratioX: 3, ratioY: 1), // Format MRZ
//     uiSettings: [
//       AndroidUiSettings(
//         toolbarTitle: 'Recadrer MRZ',
//         hideBottomControls: true,
//         lockAspectRatio: false,
//       ),
//       IOSUiSettings(title: 'Recadrer MRZ'),
//     ],
//   );

//   if (croppedFile == null) return;

//   final file = File(croppedFile.path);

//   setState(() {
//     _image = file;
//     _error = null;
//     _mrzData = null;
//   });

//   final inputImage = InputImage.fromFile(file);
//   final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
//   final recognizedText = await recognizer.processImage(inputImage);

//   print("==== OCR FINAL RECADRÉ ====");
//   print(recognizedText.text);

//   final parsed = MrzUtils.extractAndParseMrz(recognizedText.text);

//   setState(() {
//     if (parsed == null) {
//       _error = "❌ Aucun MRZ détecté.";
//     } else {
//       _mrzData = parsed;
//     }
//   });
// }


//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//     preferredSize: Size.fromHeight(kToolbarHeight),
//     child: Material(
//       elevation: 6,
//       shadowColor: Colors.black.withOpacity(0.3),
//       child:AppBar(
//         backgroundColor: Colors.white,
//         automaticallyImplyLeading: false, // <- disables leading icon
//         title: 
//           Padding(
//           padding: EdgeInsets.symmetric(vertical:15),
//         child:ListTile(
//           contentPadding: EdgeInsets.zero,
//           leading: Initicon(
//                 text: "Asma AID",
//                 size: 40,
//                 style: TextStyle(fontSize: 14,),
//                 backgroundColor: Colors.green,
//               ),
//           title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
//           subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
//         ),
//           ),
//       ),
//     ),
//       ),
//       backgroundColor: Color(0xFFF8F9FB),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(children: [
//           if (_image != null)
//             Image.file(_image!, height: 200),
//           const SizedBox(height: 16),
//           Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
//             ElevatedButton.icon(
//               icon: const Icon(Icons.camera_alt),
//               label: const Text("Caméra"),
//               onPressed: () => _getImage(ImageSource.camera),
//             ),
//             ElevatedButton.icon(
//               icon: const Icon(Icons.photo),
//               label: const Text("Galerie"),
//               onPressed: () => _getImage(ImageSource.gallery),
//             ),
//           ]),
//           const SizedBox(height: 20),
//           if (_error != null)
//             Text(_error!, style: const TextStyle(color: Colors.red)),
//           if (_mrzData != null)
//             MrzResultCard(data: _mrzData!)
//         ]),
//       ),
//     );
//   }
// }
