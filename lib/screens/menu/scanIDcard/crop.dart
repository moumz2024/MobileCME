// import 'dart:io';
// import 'dart:typed_data';
// import 'dart:ui' as ui;
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:flutter/rendering.dart';

// class CustomSignatureCropper extends StatefulWidget {
//   final File image;

//   const CustomSignatureCropper({required this.image});

//   @override
//   State<CustomSignatureCropper> createState() => _CustomSignatureCropperState();
// }

// class _CustomSignatureCropperState extends State<CustomSignatureCropper> {
//   final GlobalKey _cropKey = GlobalKey();

//   Future<File?> _cropAndSave() async {
//     try {
//       RenderRepaintBoundary boundary = _cropKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
//       ui.Image image = await boundary.toImage(pixelRatio: 3.0);
//       ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
//       final buffer = byteData!.buffer;

//       final dir = await getTemporaryDirectory();
//       final file = await File('${dir.path}/cropped_signature.png').writeAsBytes(buffer.asUint8List());

//       return file;
//     } catch (e) {
//       print("Cropping failed: $e");
//       return null;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Recadrer la signature")),
//       body: Column(
//         children: [
//           Expanded(
//             child: Center(
//               child: RepaintBoundary(
//                 key: _cropKey,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     InteractiveViewer(
//                       child: Image.file(widget.image),
//                     ),
//                     Container(
//                       width: 250,
//                       height: 100,
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.green, width: 2),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             color: Colors.white,
//             padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: Text("Annuler", style: TextStyle(color: Colors.red)),
//                 ),
//                 ElevatedButton(
//                   onPressed: () async {
//                     File? cropped = await _cropAndSave();
//                     Navigator.pop(context, cropped);
//                   },
//                   child: Text("Valider"),
//                   style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                 )
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

// signature_cropper_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;

class MRZCropperScreen extends StatefulWidget {
  final File imageFile;

  MRZCropperScreen({required this.imageFile});

  @override
  State<MRZCropperScreen> createState() => _MRZCropperScreenState();
}

class _MRZCropperScreenState extends State<MRZCropperScreen> {
  bool _loading = false;

  Future<File> _cropMRZZone() async {
    setState(() => _loading = true);

    final bytes = await widget.imageFile.readAsBytes();
    final image = img.decodeImage(bytes)!;

    // Adjust these values based on actual card proportions
    final double mrzHeightPercent = 0.25; // ~bottom 25%
    final cropHeight = (image.height * mrzHeightPercent).round();
    final cropY = image.height - cropHeight;

    final crop = img.copyCrop(
      image,
      x: 0,
      y: cropY,
      width: image.width,
      height: cropHeight,
    );

    final directory = await getTemporaryDirectory();
    final croppedFile = File('${directory.path}/mrz_cropped.png');
    await croppedFile.writeAsBytes(img.encodePng(crop));

    setState(() => _loading = false);
    return croppedFile;
  }

  @override
  void initState() {
    super.initState();
    _startCropping();
  }

  void _startCropping() async {
    final cropped = await _cropMRZZone();
    Navigator.pop(context, cropped); // return the cropped file
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: _loading
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  CircularProgressIndicator(color: Colors.green),
                  SizedBox(height: 12),
                  Text("Extraction de la zone MRZ...", style: TextStyle(color: Colors.white)),
                ],
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
