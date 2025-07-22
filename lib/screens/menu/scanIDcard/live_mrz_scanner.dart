import 'dart:async';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'mrz_utils.dart';

class LiveMrzScanner extends StatefulWidget {
  const LiveMrzScanner({super.key});
  @override
  State<LiveMrzScanner> createState() => _LiveMrzScannerState();
}
class _LiveMrzScannerState extends State<LiveMrzScanner> {
  CameraController? _controller;
  bool _isCameraReady = false;
  bool _isBusy = false;
  MrzDataWrapper? _mrzData;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _initializeCameraWithLoader();
  }

  Future<void> _initializeCameraWithLoader() async {
    try {
      final cameras = await availableCameras();
      final backCamera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
      );

      _controller = CameraController(backCamera, ResolutionPreset.medium);
      await _controller!.initialize();

      setState(() {
        _isCameraReady = true;
      });

      _timer = Timer.periodic(const Duration(seconds: 2), (_) => _processFrame());
    } catch (e) {
      print("Camera init failed: $e");
      // Optionally show error UI here
    }
  }

  Future<void> _processFrame() async {
    if (!(_controller?.value.isInitialized ?? false) || _isBusy) return;

    _isBusy = true;
    try {
      final picture = await _controller!.takePicture();
      final inputImage = InputImage.fromFilePath(picture.path);
      final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
      final visionText = await recognizer.processImage(inputImage);
      final parsed = MrzUtils.extractAndParseMrz(visionText.text);

      if (parsed != null) {
        _timer?.cancel();
        setState(() => _mrzData = parsed);
      }
    } catch (e) {
      print("Frame processing error: $e");
    }
    _isBusy = false;
  }

  @override
  void dispose() {
    _controller?.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live MRZ Scanner")),
      body: !_isCameraReady
          ? const Center(child: CircularProgressIndicator()) // 👈 Loader while camera initializes
          : Stack(
              children: [
                CameraPreview(_controller!),
                if (_mrzData != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      color: Colors.black87,
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text("✅ MRZ détecté", style: TextStyle(color: Colors.greenAccent)),
                          Text("Nom: ${_mrzData!.lastName}", style: const TextStyle(color: Colors.white)),
                          Text("Prénom(s): ${_mrzData!.firstName}", style: const TextStyle(color: Colors.white)),
                          Text("N° ID: ${_mrzData!.documentNumber}", style: const TextStyle(color: Colors.white)),
                          Text("Date de naissance: ${_mrzData!.birthDate}", style: const TextStyle(color: Colors.white)),
                          Text("Sexe: ${_mrzData!.gender}", style: const TextStyle(color: Colors.white)),
                          Text("Nationalité: ${_mrzData!.nationality}", style: const TextStyle(color: Colors.white)),
                          Text("Expiration: ${_mrzData!.expiryDate}", style: const TextStyle(color: Colors.white)),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}

// class _LiveMrzScannerState extends State<LiveMrzScanner> {
//   late CameraController _controller;
//   bool _isBusy = false;
//   MrzDataWrapper? _mrzData;
//   Timer? _timer;

//   @override
//   void initState() {
//     super.initState();
//     _startCamera();
//   }

//   Future<void> _startCamera() async {
//     final cameras = await availableCameras();
//     final back = cameras.firstWhere((c) => c.lensDirection == CameraLensDirection.back);

//     _controller = CameraController(back, ResolutionPreset.medium);
//     await _controller.initialize();

//     setState(() {}); // show preview

//     _timer = Timer.periodic(Duration(seconds: 2), (_) => _processFrame());
//   }

//   Future<void> _processFrame() async {
//     if (!_controller.value.isInitialized || _isBusy) return;

//     _isBusy = true;
//     try {
//       final file = await _controller.takePicture();
//       final inputImage = InputImage.fromFilePath(file.path);
//       final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
//       final visionText = await recognizer.processImage(inputImage);
//       final parsed = MrzUtils.extractAndParseMrz(visionText.text);

//       if (parsed != null) {
//         _timer?.cancel();
//         setState(() => _mrzData = parsed);
//       }
//     } catch (_) {
//       // Ignore
//     }
//     _isBusy = false;
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Live MRZ Scanner")),
//       body: _controller.value.isInitialized
//           ? Stack(
//               children: [
//                 CameraPreview(_controller),
//                 if (_mrzData != null)
//   Align(
//     alignment: Alignment.bottomCenter,
//     child: Container(
//       color: Colors.black87,
//       padding: EdgeInsets.all(12),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text("✅ MRZ détecté", style: TextStyle(color: Colors.greenAccent)),
//           Text("Nom: ${_mrzData!.lastName}", style: TextStyle(color: Colors.white)),
//           Text("Prénom(s): ${_mrzData!.firstName}", style: TextStyle(color: Colors.white)),
//           Text("N° ID: ${_mrzData!.documentNumber}", style: TextStyle(color: Colors.white)),
//           Text("Date de naissance: ${_mrzData!.birthDate}", style: TextStyle(color: Colors.white)),
//           Text("Sexe: ${_mrzData!.gender}", style: TextStyle(color: Colors.white)),
//           Text("Nationalité: ${_mrzData!.nationality}", style: TextStyle(color: Colors.white)),
//           Text("Expiration: ${_mrzData!.expiryDate}", style: TextStyle(color: Colors.white)),
//         ],
//       ),
//     ),
//   ),

//               ],
//             )
//           : Center(child: CircularProgressIndicator()),
//     );
//   }
// }


// import 'dart:async';
// import 'dart:io';
// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
// import 'package:mrz_parser/mrz_parser.dart';
// import 'mrz_utils.dart';

// class LiveMrzScanner extends StatefulWidget {
//   const LiveMrzScanner({super.key});

//   @override
//   State<LiveMrzScanner> createState() => _LiveMrzScannerState();
// }

// class _LiveMrzScannerState extends State<LiveMrzScanner> {
//   late CameraController _controller;
//   bool _isCameraInitialized = false;
//   bool _isProcessing = false;
//   MrzDataWrapper? _mrzData;
//   Timer? _timer;
//   BuildContext? _bottomSheetContext;


//   @override
//   void initState() {
//     super.initState();
//     _initializeCamera();
//   }

//   Future<void> _initializeCamera() async {
//     final cameras = await availableCameras();
//     final back = cameras.firstWhere(
//       (c) => c.lensDirection == CameraLensDirection.back,
//       orElse: () => cameras.first,
//     );

//     _controller = CameraController(
//       back,
//       ResolutionPreset.medium,
//       enableAudio: false,
//       imageFormatGroup: Platform.isAndroid ? ImageFormatGroup.yuv420 : ImageFormatGroup.bgra8888,
//     );

//     try {
//       await _controller.initialize();
//       setState(() => _isCameraInitialized = true);
//       _startScanning();
//     } catch (e) {
//       print('Erreur caméra : $e');
//     }
//   }

//   void _startScanning() {
//     _timer = Timer.periodic(const Duration(seconds: 2), (_) => _captureAndProcessFrame());
//   }

//   // Future<void> _captureAndProcessFrame() async {
//   //   if (!_isCameraInitialized || _isProcessing) return;

//   //   _isProcessing = true;
//   //   try {
//   //     final file = await _controller.takePicture();
//   //     final inputImage = InputImage.fromFilePath(file.path);
//   //     final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
//   //     final visionText = await recognizer.processImage(inputImage);

//   //     debugPrint("==== TEXTE OCR ====");
//   //     for (var block in visionText.blocks) {
//   //       debugPrint(block.text);
//   //     }

//   //     final parsed = MrzUtils.extractAndParseMrz(visionText.text);

//   //     if (parsed != null) {
//   //       _timer?.cancel(); // stop scanning
//   //       setState(() => _mrzData = parsed);
//   //     }
//   //   } catch (e) {
//   //     debugPrint("Erreur OCR : $e");
//   //   }
//   //   _isProcessing = false;
//   // }

// Future<void> _captureAndProcessFrame() async {
//   if (!_isCameraInitialized || _isProcessing) return;

//   _isProcessing = true;

//   if (_mrzData == null) {
//     _showLoadingBottomSheet();
//   }

//   try {
//     final file = await _controller.takePicture();
//     final inputImage = InputImage.fromFilePath(file.path);
//     final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
//     final visionText = await recognizer.processImage(inputImage);

//     final parsed = MrzUtils.extractAndParseMrz(visionText.text);

//     if (parsed != null) {
//       _timer?.cancel();
//       if (_bottomSheetContext != null) {
//         Navigator.pop(_bottomSheetContext!);
//         _bottomSheetContext = null;
//       }
//       setState(() => _mrzData = parsed);
//       await _showResultBottomSheet(parsed);
//     }
//   } catch (e) {
//     debugPrint("Erreur OCR : $e");
//   }

//   _isProcessing = false;
// }
// void _showLoadingBottomSheet() {
//   showModalBottomSheet(
//     context: context,
//     isDismissible: false,
//     backgroundColor: Colors.black87,
//     builder: (BuildContext ctx) {
//       // Save the bottom sheet context
//       _bottomSheetContext = ctx;
//       return Container(
//         padding: const EdgeInsets.all(20),
//         child: Row(
//           children: const [
//             CircularProgressIndicator(color: Colors.white),
//             SizedBox(width: 16),
//             Text("Analyse de la carte...", style: TextStyle(color: Colors.white)),
//           ],
//         ),
//       );
//     },
//   );
// }


// Future<void> _showResultBottomSheet(MrzDataWrapper data) async {
//   await showModalBottomSheet(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.black87,
//     builder: (_) => Padding(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text("✅ Données MRZ détectées",
//               style: TextStyle(color: Colors.greenAccent, fontSize: 16, fontWeight: FontWeight.bold)),
//           const SizedBox(height: 10),
//           _info("Nom", data.lastName),
//           _info("Prénom(s)", data.firstName),
//           _info("N° ID", data.documentNumber),
//           _infoDate("Naissance", data.birthDate),
//           _infoSex("Sexe", data.gender),
//           _info("Nationalité", data.nationality),
//           _infoDate("Expiration", data.expiryDate),
//         ],
//       ),
//     ),
//   );
// }


//   @override
//   void dispose() {
//     _controller.dispose();
//     _timer?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Scan ID Algérienne (MRZ)")),
//       // body: _isCameraInitialized
//       //     ? Stack(
//       //         children: [
//       //           CameraPreview(_controller),
//       //           if (_mrzData != null)
//       //             Align(
//       //               alignment: Alignment.bottomCenter,
//       //               child: Container(
//       //                 color: Colors.black87,
//       //                 padding: const EdgeInsets.all(12),
//       //                 child: Column(
//       //                   mainAxisSize: MainAxisSize.min,
//       //                   children: [
//       //                     const Text("✅ MRZ détecté", style: TextStyle(color: Colors.greenAccent)),
//       //                     _info("Nom", _mrzData!.lastName),
//       //                     _info("Prénom(s)", _mrzData!.firstName),
//       //                     _info("N° ID", _mrzData!.documentNumber),
//       //                     _infoDate("Naissance", _mrzData!.birthDate),
//       //                     _infoSex("Sexe", _mrzData!.gender),
//       //                     _info("Nationalité", _mrzData!.nationality),
//       //                     _infoDate("Expiration", _mrzData!.expiryDate),
//       //                   ],
//       //                 ),
//       //               ),
//       //             )
//       //         ],
//       //       )
//       //     : const Center(child: CircularProgressIndicator()),
//       body: _isCameraInitialized
//     ? Stack(
//         children: [
//           CameraPreview(_controller),
//         ],
//       )
//     : const Center(child: CircularProgressIndicator()),

//     );
//   }

//   Widget _info(String label, String? value) {
//     return Text(
//       "$label : ${value ?? '-'}",
//       style: const TextStyle(color: Colors.white),
//     );
//   }
//   Widget _infoDate(String label, DateTime? value) {
//     return Text(
//       "$label : ${value ?? '-'}",
//       style: const TextStyle(color: Colors.white),
//     );
//   }
//   Widget _infoSex(String label, Sex? value) {
//     return Text(
//       "$label : ${value ?? '-'}",
//       style: const TextStyle(color: Colors.white),
//     );
//   }
// }

