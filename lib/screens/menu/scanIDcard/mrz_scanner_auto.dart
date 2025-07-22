// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:image/image.dart' as img;
// import 'mrz_utils.dart';

// class MrzScannerAutoPage extends StatefulWidget {
//   const MrzScannerAutoPage({super.key});

//   @override
//   State<MrzScannerAutoPage> createState() => _MrzScannerAutoPageState();
// }

// class _MrzScannerAutoPageState extends State<MrzScannerAutoPage> {
//   File? _image;
//   MrzDataWrapper? _mrzData;
//   String? _error;

//   Future<void> _getImageWithAutoMrz(ImageSource source) async {
//     final picked = await ImagePicker().pickImage(source: source);
//     if (picked == null) return;

//     final file = File(picked.path);
//     setState(() {
//       _image = file;
//       _error = null;
//       _mrzData = null;
//     });

//     final inputImage = InputImage.fromFile(file);
//     final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
//     final visionText = await recognizer.processImage(inputImage);
//     final blocks = visionText.blocks;

//     final mrzCandidates = blocks.where((block) {
//       final text = block.text.replaceAll(' ', '');
//       final hasBrackets = text.contains('<');
//       final isLikelyMRZ = RegExp(r'^[A-Z0-9<]{20,35}$').hasMatch(text);
//       return hasBrackets && isLikelyMRZ;
//     }).toList();

//     mrzCandidates.sort((a, b) => a.boundingBox.top.compareTo(b.boundingBox.top));

//     List<TextBlock>? bestThree;
//     for (int i = 0; i <= mrzCandidates.length - 3; i++) {
//       final b1 = mrzCandidates[i];
//       final b2 = mrzCandidates[i + 1];
//       final b3 = mrzCandidates[i + 2];

//       final yDist1 = (b2.boundingBox.top - b1.boundingBox.bottom).abs();
//       final yDist2 = (b3.boundingBox.top - b2.boundingBox.bottom).abs();

//       if (yDist1 < 30 && yDist2 < 30) {
//         bestThree = [b1, b2, b3];
//         break;
//       }
//     }

//     if (bestThree == null) {
//       setState(() => _error = "❌ Aucun MRZ détecté.");
//       return;
//     }

//     final rects = bestThree.map((b) => b.boundingBox).toList();
//     final fullRect = rects.reduce((a, b) => a.expandToInclude(b));

//     final rawBytes = await file.readAsBytes();
//     final image = img.decodeImage(rawBytes);
//     if (image == null) {
//       setState(() => _error = "❌ Impossible de décoder l'image.");
//       return;
//     }

//     final cropped = img.copyCrop(
//       image,
//       x:fullRect.left.toInt().clamp(0, image.width - 1),
//       y:fullRect.top.toInt().clamp(0, image.height - 1),
//       width:fullRect.width.toInt().clamp(1, image.width),
//       height:fullRect.height.toInt().clamp(1, image.height),
//     );

//     final gray = img.grayscale(cropped);
//     final tempPath = '${file.parent.path}/mrz_cropped.jpg';
//     final croppedFile = File(tempPath)..writeAsBytesSync(img.encodeJpg(gray));

//     final croppedInputImage = InputImage.fromFile(croppedFile);
//     final croppedText = await recognizer.processImage(croppedInputImage);

//     print("==== TEXTE OCR MRZ DÉTECTÉ ====\n${croppedText.text}");

//     final parsed = MrzUtils.extractAndParseMrz(croppedText.text);
//     setState(() {
//       if (parsed == null) {
//         _error = "❌ Aucun MRZ détecté.";
//       } else {
//         _mrzData = parsed;
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Scan MRZ Auto', style: TextStyle(color: Colors.white)),
//         backgroundColor: Colors.teal,
//       ),
//       backgroundColor: Colors.grey[100],
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             if (_image != null)
//               Image.file(_image!, height: 200),
//             const SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ElevatedButton.icon(
//                   icon: const Icon(Icons.camera),
//                   label: const Text("Caméra"),
//                   onPressed: () => _getImageWithAutoMrz(ImageSource.camera),
//                 ),
//                 ElevatedButton.icon(
//                   icon: const Icon(Icons.photo),
//                   label: const Text("Galerie"),
//                   onPressed: () => _getImageWithAutoMrz(ImageSource.gallery),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 20),
//             if (_error != null)
//               Text(_error!, style: const TextStyle(color: Colors.red)),
//             if (_mrzData != null)
//               Card(
//                 color: Colors.white,
//                 elevation: 4,
//                 child: Padding(
//                   padding: const EdgeInsets.all(12),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("📄 MRZ détecté :", style: TextStyle(fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 8),
//                       for (final line in _mrzData!.lines)
//                         Text(line, style: const TextStyle(fontFamily: 'monospace')),
//                       const SizedBox(height: 12),
//                       Text("👤 Nom: ${_mrzData!.mrz.surnames}"),
//                       Text("👤 Prénom(s): ${_mrzData!.mrz.givenNames}"),
//                       Text("🆔 Numéro: ${_mrzData!.mrz.documentNumber}"),
//                     ],
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }
