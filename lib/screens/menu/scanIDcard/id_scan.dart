import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

/// Scans the *back* (French side) of an Algerian CNI and extracts every field
/// that appears in its three-line MRZ (TD-1 format).
class AlgerianIdMrzScanner extends StatefulWidget {
  @override
  State<AlgerianIdMrzScanner> createState() => _AlgerianIdMrzScannerState();
}

class _AlgerianIdMrzScannerState extends State<AlgerianIdMrzScanner> {
  File? _photo;
  Map<String, String> _fields = {};
  bool _busy = false;

  /* ─────────────────────────  MAIN FLOW  ───────────────────────── */


Future<void> _scan() async {
  final picker = ImagePicker();
  final shot = await picker.pickImage(source: ImageSource.camera);
  if (shot == null) return;

  final croppedFile = await ImageCropper().cropImage(
    sourcePath: shot.path,
    compressFormat: ImageCompressFormat.jpg,
    compressQuality: 100,
    uiSettings: [
      AndroidUiSettings(
        toolbarTitle: 'Rogner l\'image',
        toolbarColor: Colors.green,
        toolbarWidgetColor: Colors.white,
        hideBottomControls: false,
        lockAspectRatio: false,
      ),
      IOSUiSettings(
        title: 'Rogner l\'image',
        aspectRatioLockEnabled: false,
      ),
    ],
  );

  if (croppedFile == null) return;

  setState(() {
    _busy = true;
    _photo = File(croppedFile.path);
    _fields = {};
  });

  final input = InputImage.fromFile(_photo!);
  final ocr = TextRecognizer(script: TextRecognitionScript.latin);
  final result = await ocr.processImage(input);
  await ocr.close();

  _fields = _parseMrz(result.text);

  setState(() => _busy = false);
}


  /* ─────────────────────────  MRZ PARSER  ───────────────────────── */

  /// Parses a TD-1 (3-line, 30-character) MRZ block.
  /// Returns a map ready to display in the UI.
  Map<String, String> _parseMrz(String rawText) {
    // 1. Collect all candidate lines that *look* like MRZ lines
    final mrzLines = rawText
    .split('\n')
    .map((l) => l.trim().toUpperCase().replaceAll(' ', ''))
    .where((l) =>
        l.length >= 25 &&
        l.contains(RegExp(r'<{2,}')) &&
        RegExp(r'^[A-Z0-9<]+$').hasMatch(l))
    .toList();


    if (mrzLines.length < 3) {
      return {'Erreur': 'MRZ non détectée (3 lignes requises)'};
    }

    // TD-1 → exactly 3 lines; keep the first three that match.
    final l1 = mrzLines[0];
    final l2 = mrzLines[1];
    final l3 = mrzLines[2];

    // Small helper that guards against short lines
    String _safe(String line, int start, int end) =>
        line.length >= end ? line.substring(start, end) : '';

    try {
      /* ───── Line 1 ───── */
      final docNumberRaw  = _safe(l1, 5, 14);          // 9 chars
      final docCheckDigit = _safe(l1, 14, 15);         // 1 char
      final docNumber     = '$docNumberRaw$docCheckDigit'.replaceAll('<', '');

      /* ───── Line 2 ───── */
      final birthRaw      = _safe(l2, 0, 6);           // YYMMDD
      final sex           = _safe(l2, 7, 8);           // M / F / < (X)
      final expRaw        = _safe(l2, 8, 14);          // YYMMDD
      final nationality   = _safe(l2, 15, 18);         // DZA

      /* ───── Line 3 (names) ───── */
      final nameParts     = l3.split('<<');
      final lastName      = nameParts[0].replaceAll('<', ' ').trim();
      final firstNames    = nameParts.length > 1
          ? nameParts[1].replaceAll('<', ' ').trim()
          : '';

      /* ───── Helpers ───── */
      String _formatDate(String yymmdd) {
        if (!RegExp(r'^\d{6}$').hasMatch(yymmdd)) return 'Invalide';
        final yy        = int.parse(yymmdd.substring(0, 2));
        final mm        = yymmdd.substring(2, 4);
        final dd        = yymmdd.substring(4, 6);
        final nowYY     = DateTime.now().year % 100;
        final fullYear  = yy <= nowYY + 20 ? 2000 + yy : 1900 + yy;
        return '$dd/$mm/$fullYear';
      }

      return {
        'Nom'              : lastName,
        'Prénom(s)'        : firstNames,
        'Numéro ID'        : docNumber,
        'Date de naissance': _formatDate(birthRaw),
        'Sexe'             : sex == 'M'
                              ? 'Masculin'
                              : sex == 'F'
                                  ? 'Féminin'
                                  : 'Indéfini',
        'Nationalité'      : nationality,
        'Date d\'expiration': _formatDate(expRaw),
      };
    } catch (e) {
      return {'Erreur': 'Parsing MRZ impossible : $e'};
    }
  }

bool _canAddContact() {
  final requiredKeys = [
    'Nom',
    'Prénom(s)',
    'Numéro ID',
    'Date de naissance',
    'Sexe',
    'Nationalité',
    'Date d\'expiration',
  ];

  for (final key in requiredKeys) {
    if (!_fields.containsKey(key) || _fields[key]!.trim().isEmpty) {
      return false;
    }
  }

  return true;
}

  /* ─────────────────────────  UI  ───────────────────────── */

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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            ElevatedButton.icon(
              icon : const Icon(Icons.camera_alt),
              label: const Text('Scanner la carte'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: _scan,
            ),
            if (_busy) ...[
              const SizedBox(height: 24),
              const Center(child: CircularProgressIndicator(color: Colors.green)),
            ],
            if (_photo != null && !_busy) ...[
              const SizedBox(height: 24),
              const Text('Image capturée :', style: TextStyle(fontWeight: FontWeight.bold)),
              Image.file(_photo!, height: 220),
            ],
           
            if (_fields.isNotEmpty) ...[
  const SizedBox(height: 24),
  const Text('Données extraites :',
      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
  ..._fields.entries.map((e) => Text('${e.key} : ${e.value}')),

  const SizedBox(height: 24),

  if (_canAddContact()) 
    ElevatedButton.icon(
      icon : const Icon(Icons.person_add),
      label: const Text('Ajouter le contact'),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      onPressed: () {
        // TODO: Add contact saving logic here
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Contact ajouté !'))
        );
      },
    ),
],

          ],
        ),
      ),
    );
  }
}




// import 'dart:io';
// import 'dart:typed_data';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:crop_your_image/crop_your_image.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

// class AlgerianIdMrzScanner extends StatefulWidget {
//   @override
//   State<AlgerianIdMrzScanner> createState() => _AlgerianIdMrzScannerState();
// }

// class _AlgerianIdMrzScannerState extends State<AlgerianIdMrzScanner> {
//   final _cropController = CropController();

//   Uint8List? _originalImageData;
//   Uint8List? _croppedImageData;
//   Map<String, String> _fields = {};
//   bool _busy = false;

//   Future<void> _pickAndCropImage() async {
//     final picker = ImagePicker();
//     final shot = await picker.pickImage(source: ImageSource.camera);
//     if (shot == null) return;

//     final bytes = await shot.readAsBytes();

//     setState(() {
//       _originalImageData = bytes;
//       _fields = {};
//       _croppedImageData = null;
//     });
//   }

//   Future<void> _runOcr(Uint8List imageBytes) async {
//     setState(() => _busy = true);
//     final inputImage = InputImage.fromFilePath(
//       (await _writeTempImage(imageBytes)).path,
//     );
//     final ocr = TextRecognizer(script: TextRecognitionScript.latin);
//     final result = await ocr.processImage(inputImage);
//     await ocr.close();

//     final text = result.text;
//     _fields = _parseMrz(text);
//     setState(() => _busy = false);
//   }

//   Future<File> _writeTempImage(Uint8List bytes) async {
//     final tempDir = Directory.systemTemp;
//     final file = File('${tempDir.path}/cropped_mrz.jpg');
//     return await file.writeAsBytes(bytes, flush: true);
//   }

//   Map<String, String> _parseMrz(String rawText) {
//     final mrzLines = rawText
//         .split('\n')
//         .map((l) => l.trim().toUpperCase().replaceAll(' ', ''))
//         .where((l) =>
//             l.length >= 25 &&
//             l.contains(RegExp(r'<{2,}')) &&
//             RegExp(r'^[A-Z0-9<]+$').hasMatch(l))
//         .toList();

//     if (mrzLines.length < 3) {
//       return {'Erreur': 'MRZ non détectée (3 lignes requises)'};
//     }

//     final l1 = mrzLines[0];
//     final l2 = mrzLines[1];
//     final l3 = mrzLines[2];

//     String _safe(String line, int start, int end) =>
//         line.length >= end ? line.substring(start, end) : '';

//     try {
//       final docNumberRaw = _safe(l1, 5, 14);
//       final docCheckDigit = _safe(l1, 14, 15);
//       final docNumber = '$docNumberRaw$docCheckDigit'.replaceAll('<', '');

//       final birthRaw = _safe(l2, 0, 6);
//       final sex = _safe(l2, 7, 8);
//       final expRaw = _safe(l2, 8, 14);
//       final nationality = _safe(l2, 15, 18);

//       final nameParts = l3.split('<<');
//       final lastName = nameParts[0].replaceAll('<', ' ').trim();
//       final firstNames = nameParts.length > 1
//           ? nameParts[1].replaceAll('<', ' ').trim()
//           : '';

//       String _formatDate(String yymmdd) {
//         if (!RegExp(r'^\d{6}$').hasMatch(yymmdd)) return 'Invalide';
//         final yy = int.parse(yymmdd.substring(0, 2));
//         final mm = yymmdd.substring(2, 4);
//         final dd = yymmdd.substring(4, 6);
//         final nowYY = DateTime.now().year % 100;
//         final fullYear = yy <= nowYY + 20 ? 2000 + yy : 1900 + yy;
//         return '$dd/$mm/$fullYear';
//       }

//       return {
//         'Nom': lastName,
//         'Prénom(s)': firstNames,
//         'Numéro ID': docNumber,
//         'Date de naissance': _formatDate(birthRaw),
//         'Sexe': sex == 'M'
//             ? 'Masculin'
//             : sex == 'F'
//                 ? 'Féminin'
//                 : 'Indéfini',
//         'Nationalité': nationality,
//         'Date d\'expiration': _formatDate(expRaw),
//       };
//     } catch (e) {
//       return {'Erreur': 'Parsing MRZ impossible : $e'};
//     }
//   }

//   bool _canAddContact() {
//     final requiredKeys = [
//       'Nom',
//       'Prénom(s)',
//       'Numéro ID',
//       'Date de naissance',
//       'Sexe',
//       'Nationalité',
//       'Date d\'expiration',
//     ];

//     for (final key in requiredKeys) {
//       if (!_fields.containsKey(key) || _fields[key]!.trim().isEmpty) {
//         return false;
//       }
//     }
//     return true;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Scanner CNI (MRZ)'),
//         backgroundColor: Colors.green,
//       ),
//       body: _originalImageData == null
//           ? Center(
//               child: ElevatedButton.icon(
//                 onPressed: _pickAndCropImage,
//                 icon: Icon(Icons.camera_alt),
//                 label: Text('Prendre une photo'),
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//               ),
//             )
//           : _croppedImageData == null
//               ? Column(
//                   children: [
//                     Expanded(
//                       child: Crop(
//                         image: _originalImageData!,
//                         controller: _cropController,
//                         onCropped: (data) async {
//                           setState(() => _croppedImageData = data as Uint8List?);
//                           await _runOcr(data as Uint8List);
//                         },
//                         withCircleUi: false,
//                         // initialSize: 0.9,
//                         aspectRatio: 3 / 1,
//                         baseColor: Colors.black,
//                         maskColor: Colors.black.withOpacity(0.6),
//                         cornerDotBuilder: (size, edge) =>
//                             const DotControl(color: Colors.green),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: ElevatedButton.icon(
//                         icon: Icon(Icons.check),
//                         label: Text("Scanner cette zone"),
//                         onPressed: () => _cropController.crop(),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.green,
//                           foregroundColor: Colors.white,
//                         ),
//                       ),
//                     )
//                   ],
//                 )
//               : Padding(
//                   padding: const EdgeInsets.all(16),
//                   child: ListView(
//                     children: [
//                       Image.memory(_croppedImageData!, height: 180),
//                       if (_busy)
//                         const Padding(
//                           padding: EdgeInsets.all(24),
//                           child: Center(
//                             child:
//                                 CircularProgressIndicator(color: Colors.green),
//                           ),
//                         ),
//                       if (_fields.isNotEmpty)
//                         ...[
//                           const SizedBox(height: 16),
//                           Text('Données extraites :',
//                               style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.green)),
//                           ..._fields.entries
//                               .map((e) => Text('${e.key} : ${e.value}')),
//                           const SizedBox(height: 24),
//                           if (_canAddContact())
//                             ElevatedButton.icon(
//                               icon: Icon(Icons.person_add),
//                               label: Text('Ajouter le contact'),
//                               onPressed: () {
//                                 ScaffoldMessenger.of(context).showSnackBar(
//                                   SnackBar(
//                                       content: Text('Contact ajouté avec succès')),
//                                 );
//                               },
//                               style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.green),
//                             )
//                         ]
//                     ],
//                   ),
//                 ),
//     );
//   }
// }








 // if (_fields.isNotEmpty) ...[
            //   const SizedBox(height: 24),
            //   const Text('Données extraites :',
            //       style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
            //   ..._fields.entries.map((e) => Text('${e.key} : ${e.value}')),
            // ],


// // lib/algerian_id_mrz_crop_scanner.dart
// import 'dart:io';
// import 'dart:ui' as ui;
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
// import 'package:image/image.dart' as img;
// import 'package:path_provider/path_provider.dart';

// /* ─────────────────────────────────────────────────────────────── */
// /*                1.  MAIN SCANNER PAGE                           */
// /* ─────────────────────────────────────────────────────────────── */

// class AlgerianIdMrzCropScanner extends StatefulWidget {
//   @override
//   State<AlgerianIdMrzCropScanner> createState() =>
//       _AlgerianIdMrzCropScannerState();
// }

// class _AlgerianIdMrzCropScannerState extends State<AlgerianIdMrzCropScanner> {
//   File? _mrzImage;                  // Cropped MRZ zone
//   Map<String, String> _fields = {}; // Parsed MRZ fields
//   bool _busy = false;

//   Future<void> _takePictureAndCrop() async {
//     final picker = ImagePicker();
//     final shot = await picker.pickImage(source: ImageSource.camera);
//     if (shot == null) return;

//     // Open manual crop as a new full page
//     final croppedFile = await Navigator.push<File?>(
//       context,
//       MaterialPageRoute(
//         builder: (_) =>
//             ResizableMrzCropScreen(imageFile: File(shot.path)),
//       ),
//     );
//     if (croppedFile == null) return;

//     setState(() {
//       _busy = true;
//       _mrzImage = croppedFile;
//       _fields.clear();
//     });

//     await _performOcrAndParse(croppedFile);

//     setState(() => _busy = false);
//   }

//   Future<void> _performOcrAndParse(File imageFile) async {
//     final input = InputImage.fromFile(imageFile);
//     final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
//     final recognised = await recognizer.processImage(input);
//     await recognizer.close();

//     _fields = _parseMrz(recognised.text);
//   }

//   Map<String, String> _parseMrz(String text) {
//     final lines = text
//         .split('\n')
//         .map((l) => l.trim().toUpperCase().replaceAll(' ', ''))
//         .where((l) => l.length >= 25 && l.contains('<<'))
//         .toList();

//     if (lines.length < 3) {
//       return {'Erreur': 'MRZ non détectée (3 lignes requises)'};
//     }

//     final l1 = lines[0];
//     final l2 = lines[1];
//     final l3 = lines[2];

//     String safe(String line, int start, int end) =>
//         line.length >= end ? line.substring(start, end) : '';

//     try {
//       final docNumRaw = safe(l1, 5, 14);
//       final docChk = safe(l1, 14, 15);
//       final docNum = '$docNumRaw$docChk'.replaceAll('<', '');

//       final birthRaw = safe(l2, 0, 6); // YYMMDD
//       final sex = safe(l2, 7, 8);
//       final expRaw = safe(l2, 8, 14); // YYMMDD
//       final nationality = safe(l2, 15, 18);

//       final nameParts = l3.split('<<');
//       final lastName = nameParts[0].replaceAll('<', ' ').trim();
//       final firstNames =
//           nameParts.length > 1 ? nameParts[1].replaceAll('<', ' ').trim() : '';

//       String fmtDate(String yymmdd) {
//         if (!RegExp(r'^\d{6}$').hasMatch(yymmdd)) return 'Invalide';
//         final yy = int.parse(yymmdd.substring(0, 2));
//         final mm = yymmdd.substring(2, 4);
//         final dd = yymmdd.substring(4, 6);
//         final nowYY = DateTime.now().year % 100;
//         final fullYear = yy <= nowYY + 20 ? 2000 + yy : 1900 + yy;
//         return '$dd/$mm/$fullYear';
//       }

//       return {
//         'Nom': lastName,
//         'Prénom(s)': firstNames,
//         'Numéro ID': docNum,
//         'Date de naissance': fmtDate(birthRaw),
//         'Sexe': sex == 'M'
//             ? 'Masculin'
//             : sex == 'F'
//                 ? 'Féminin'
//                 : 'Indéfini',
//         'Nationalité': nationality,
//         'Date d\'expiration': fmtDate(expRaw),
//       };
//     } catch (e) {
//       return {'Erreur': 'Parsing MRZ impossible : $e'};
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Scanner CNI algérienne (MRZ)'),
//         backgroundColor: Colors.green,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: ListView(
//           children: [
//             ElevatedButton.icon(
//               icon: const Icon(Icons.camera_alt),
//               label: const Text('Prendre photo puis recadrer MRZ'),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.green,
//                 foregroundColor: Colors.white,
//               ),
//               onPressed: _takePictureAndCrop,
//             ),
//             if (_busy) ...[
//               const SizedBox(height: 24),
//               const Center(child: CircularProgressIndicator(color: Colors.green)),
//             ],
//             if (_mrzImage != null && !_busy) ...[
//               const SizedBox(height: 24),
//               const Text('Zone MRZ recadrée :',
//                   style: TextStyle(fontWeight: FontWeight.bold)),
//               Image.file(_mrzImage!, height: 160),
//             ],
//             if (_fields.isNotEmpty) ...[
//               const SizedBox(height: 24),
//               const Text('Données extraites :',
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold, color: Colors.green)),
//               ..._fields.entries.map((e) => Text('${e.key} : ${e.value}')),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// /* ─────────────────────────────────────────────────────────────── */
// /*         2.  CUSTOM RESIZABLE CROP SCREEN                        */
// /* ─────────────────────────────────────────────────────────────── */

// class ResizableMrzCropScreen extends StatefulWidget {
//   final File imageFile;

//   const ResizableMrzCropScreen({required this.imageFile});

//   @override
//   State<ResizableMrzCropScreen> createState() => _ResizableMrzCropScreenState();
// }

// class _ResizableMrzCropScreenState extends State<ResizableMrzCropScreen> {
//   bool _cropping = false;
//   final GlobalKey _imgKey = GlobalKey();
//   Rect rect = const Rect.fromLTWH(40, 300, 300, 70);
//   late ui.Image _uiImage;
//   bool _loading = true;

//   @override
//   void initState() {
//     super.initState();
//     _loadUiImage();
//   }

//   Future<void> _loadUiImage() async {
//     final bytes = await widget.imageFile.readAsBytes();
//     final codec = await ui.instantiateImageCodec(bytes);
//     final frame = await codec.getNextFrame();
//     setState(() {
//       _uiImage = frame.image;
//       _loading = false;
//     });
//   }

//  Future<void> _cropAndPop() async {
//   setState(() => _cropping = true);

//   try {
//     final origin = img.decodeImage(await widget.imageFile.readAsBytes())!;
//     final rb = _imgKey.currentContext!.findRenderObject() as RenderBox;
//     final widgetSize = rb.size;

//     final imageRatio = _uiImage.width / _uiImage.height;
//     final widgetRatio = widgetSize.width / widgetSize.height;

//     late double displayedWidth;
//     late double displayedHeight;
//     double dx = 0, dy = 0;

//     if (imageRatio > widgetRatio) {
//       displayedWidth = widgetSize.width;
//       displayedHeight = displayedWidth / imageRatio;
//       dy = (widgetSize.height - displayedHeight) / 2;
//     } else {
//       displayedHeight = widgetSize.height;
//       displayedWidth = displayedHeight * imageRatio;
//       dx = (widgetSize.width - displayedWidth) / 2;
//     }

//     final adjustedLeft = (rect.left - dx).clamp(0, displayedWidth);
//     final adjustedTop = (rect.top - dy).clamp(0, displayedHeight);
//     final adjustedWidth = rect.width.clamp(0, displayedWidth - adjustedLeft);
//     final adjustedHeight = rect.height.clamp(0, displayedHeight - adjustedTop);

//     final scaleX = _uiImage.width / displayedWidth;
//     final scaleY = _uiImage.height / displayedHeight;

//     final cropLeftPx = (adjustedLeft * scaleX).round();
//     final cropTopPx = (adjustedTop * scaleY).round();
//     final cropWidthPx = (adjustedWidth * scaleX).round();
//     final cropHeightPx = (adjustedHeight * scaleY).round();

//     final cropped = img.copyCrop(
//       origin,
//       x: cropLeftPx,
//       y: cropTopPx,
//       width: cropWidthPx,
//       height: cropHeightPx,
//     );

//     final dir = await getTemporaryDirectory();
//     final path = '${dir.path}/cropped_mrz_${DateTime.now().millisecondsSinceEpoch}.jpg';
//     final f = File(path)..writeAsBytesSync(img.encodeJpg(cropped));

//     Navigator.pop(context, f);
//   } catch (e) {
//     setState(() => _cropping = false);
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Erreur lors du recadrage : $e')),
//     );
//   }
// }


//   @override
// Widget build(BuildContext context) {
//   if (_loading) {
//     return const Scaffold(
//       body: Center(child: CircularProgressIndicator(color: Colors.green)),
//     );
//   }

//   return Scaffold(
//     appBar: AppBar(title: const Text('Recadrez la MRZ')),
//     body: Stack(
//       children: [
//         Positioned.fill(
//           child: Image.file(widget.imageFile, key: _imgKey, fit: BoxFit.contain),
//         ),
//         Positioned(
//           left: rect.left,
//           top: rect.top,
//           child: GestureDetector(
//             onPanUpdate: (d) => setState(() => rect = rect.shift(d.delta)),
//             child: Container(
//               width: rect.width,
//               height: rect.height,
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.red, width: 2),
//                 color: Colors.red.withOpacity(0.15),
//               ),
//               child: Stack(children: [
//                 Positioned(
//                   right: -12,
//                   bottom: -12,
//                   child: GestureDetector(
//                     onPanUpdate: (d) => setState(() {
//                       rect = Rect.fromLTWH(
//                         rect.left,
//                         rect.top,
//                         (rect.width + d.delta.dx).clamp(80, MediaQuery.of(context).size.width - rect.left),
//                         (rect.height + d.delta.dy).clamp(40, MediaQuery.of(context).size.height - rect.top),
//                       );
//                     }),
//                     child: Container(
//                       width: 24,
//                       height: 24,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         border: Border.all(color: Colors.red),
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(Icons.drag_handle, size: 16, color: Colors.red),
//                     ),
//                   ),
//                 ),
//               ]),
//             ),
//           ),
//         ),
//         if (_cropping)
//           Positioned.fill(
//             child: Container(
//               color: Colors.black45,
//               child: const Center(
//                 child: CircularProgressIndicator(color: Colors.white),
//               ),
//             ),
//           ),
//       ],
//     ),
//     floatingActionButton: FloatingActionButton.extended(
//       onPressed: _cropping ? null : _cropAndPop,
//       icon: const Icon(Icons.check),
//       label: const Text('Valider'),
//       backgroundColor: Colors.green,
//     ),
//   );
// }
// }
