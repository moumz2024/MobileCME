import 'package:calendar_cc/flutter_calendar_event.dart';
// import 'package:document_scanner_flutter/configs/configs.dart';
// import 'package:document_scanner_flutter/document_scanner_flutter.dart';
import 'package:cunning_document_scanner/cunning_document_scanner.dart';
import 'package:flutter/material.dart';
import 'package:calendar_cc/calendar.dart';
import 'package:prospectra/screens/menu/calendar/models/customevent.dart';
import 'package:prospectra/screens/menu/calendar/eventmodify.dart';
import 'package:prospectra/screens/menu/checkin-out/dialog1.dart';
import 'package:prospectra/screens/menu/contacts/models/contact.dart';
import 'package:prospectra/screens/menu/contacts/pages/details.dart';
import 'package:prospectra/screens/menu/timer/floatTimer.dart';
import 'package:flutter_initicon/flutter_initicon.dart'; // For CustomEvent
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:animated_icon/animated_icon.dart';
import 'package:rive_animated_icon/rive_animated_icon.dart';
import 'dart:math';
import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:open_file/open_file.dart';

// import 'package:lite_rolling_switch/lite_rolling_switch.dart';

class EventDetailsPage extends StatefulWidget {
  CustomEvent event;

  EventDetailsPage({super.key, required this.event});

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> with SingleTickerProviderStateMixin{
  bool _isGeneralExpanded = true;
  bool _isTypeExpanded = true;
  bool _isParticipantsExpanded = true;
  final ImagePicker _picker = ImagePicker();


  // Future<void> _capturePdf() async {
  //   try {
  //     // Pick image from camera
  //     final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
  //     if (photo == null) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text('Aucune photo capturée')),
  //       );
  //       return;
  //     }

  //     // Load the image file
  //     final imageFile = File(photo.path);
  //     final imageBytes = await imageFile.readAsBytes();

  //     // Create PDF document
  //     final pdf = pw.Document();

  //     final pdfImage = pw.MemoryImage(imageBytes);

  //     pdf.addPage(pw.Page(build: (context) {
  //       return pw.Center(child: pw.Image(pdfImage));
  //     }));

  //     // Get app documents directory to save PDF
  //     final dir = await getApplicationDocumentsDirectory();

  //     final pdfFile = File('${dir.path}/compte_rendu_${DateTime.now().millisecondsSinceEpoch}.pdf');

  //     await pdfFile.writeAsBytes(await pdf.save());

  //     setState(() {
  //       widget.event = CustomEvent(
  //         title: widget.event.title,
  //         startTime: widget.event.startTime,
  //         endTime: widget.event.endTime,
  //         participants: widget.event.participants,
  //         type: widget.event.type,
  //         pdfPath: pdfFile.path,
  //         color: widget.event.color,
  //         description: widget.event.description,
  //         isAllDay: widget.event.isAllDay,
  //         isMultiDay: widget.event.isMultiDay,
  //         isDone: widget.event.isDone,
  //       );
  //     });

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('PDF enregistré avec succès')),
  //     );
  //   } catch (e) {
  //     print('Erreur lors de la capture PDF: $e');
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('Erreur lors de la capture PDF')),
  //     );
  //   }
  // }
//   Future<void> _capturePdf() async {
//   try {
//     // Launch document scanner (uses camera + auto-crop)
//     final File? scannedImage = await DocumentScannerFlutter.launch(context, 
//       source: ScannerFileSource.CAMERA);

//     if (scannedImage == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Aucune image scannée')),
//       );
//       return;
//     }

//     final imageBytes = await scannedImage.readAsBytes();

//     // Create PDF document
//     final pdf = pw.Document();
//     final pdfImage = pw.MemoryImage(imageBytes);

//     pdf.addPage(
//       pw.Page(
//         build: (context) => pw.Center(child: pw.Image(pdfImage)),
//       ),
//     );

//     // Save to file
//     final dir = await getApplicationDocumentsDirectory();
//     final pdfFile = File('${dir.path}/compte_rendu_${DateTime.now().millisecondsSinceEpoch}.pdf');
//     await pdfFile.writeAsBytes(await pdf.save());

//     // Update event
//     setState(() {
//       widget.event = CustomEvent(
//         title: widget.event.title,
//         startTime: widget.event.startTime,
//         endTime: widget.event.endTime,
//         participants: widget.event.participants,
//         type: widget.event.type,
//         pdfPath: pdfFile.path,
//         color: widget.event.color,
//         description: widget.event.description,
//         isAllDay: widget.event.isAllDay,
//         isMultiDay: widget.event.isMultiDay,
//         isDone: widget.event.isDone,
//       );
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('PDF enregistré avec succès')),
//     );
//   } catch (e) {
//     print('Erreur lors de la capture PDF: $e');
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Erreur lors de la capture PDF')),
//     );
//   }
// }


Future<void> _scanAndCreatePdf() async {
  try {
    // Step 1: Open scanner
    final List<String>? scannedPaths = await CunningDocumentScanner.getPictures();

    if (scannedPaths == null || scannedPaths.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Scan annulé')));
      return;
    }

    // Step 2: Create a PDF from scanned images
    final pdf = pw.Document();
    for (final path in scannedPaths) {
      final imageBytes = await File(path).readAsBytes();
      final pdfImage = pw.MemoryImage(imageBytes);
      pdf.addPage(pw.Page(
        build: (context) => pw.Center(child: pw.Image(pdfImage)),
      ));
    }

    // Step 3: Save the PDF file
    final dir = await getApplicationDocumentsDirectory();
    final pdfFile = File('${dir.path}/scan_${DateTime.now().millisecondsSinceEpoch}.pdf');
    await pdfFile.writeAsBytes(await pdf.save());

    // Step 4: Attach to your event
    setState(() {
      widget.event = widget.event.copyWith(pdfPath: pdfFile.path);
    });

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('PDF enregistré avec succès')));
  } catch (e) {
    print('Erreur de scan ou PDF: $e');
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erreur lors de la création du PDF')));
  }
}


  void _openPdf() {
    if (widget.event.pdfPath == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Aucun PDF attaché')),
      );
      return;
    }
    OpenFile.open(widget.event.pdfPath);
  }


  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final participants = (event as dynamic).participants as List<Contact>?;

    return Scaffold(
      appBar: PreferredSize(
  preferredSize: Size.fromHeight(kToolbarHeight),
  child: Material(
    elevation: 6,
    shadowColor: Colors.black.withOpacity(0.3),
    child: AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      title: Padding(
        padding: EdgeInsets.symmetric(vertical: 15),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Initicon(
            text: "Asma AID",
            size: 40,
            style: TextStyle(fontSize: 14),
            backgroundColor: Colors.green,
          ),
          title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
          subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
        ),
      ),
      actions: [
        IconButton(
                icon: Icon(Icons.picture_as_pdf, color: event.pdfPath != null ? Colors.red : Colors.black87),
                tooltip: "Joindre le compte rendu de la visite ou rendez-vous via la caméra de téléphone sous format PDF",
                onPressed: () {
                  if (event.pdfPath == null) {
                    _scanAndCreatePdf();
                  } else {
                    // If PDF already attached, open it
                    _openPdf();
                  }
                },
              ),
        IconButton(
          icon: Icon(Icons.edit, color: Colors.black87),
          tooltip: 'Modify Event',
          onPressed: () {
            // Navigate to your event editing screen or show a dialog
            // For example:
            Navigator.push(context, MaterialPageRoute(builder: (_) => EventModifyScreen(event: event,)));
          },
        ),
         IconButton(
          icon: Icon(Icons.delete, color: Colors.black87),
          tooltip: 'Delete Event',
          onPressed: () {
            showDialog(
  context: context,
  builder: (context) => Theme(
    data: Theme.of(context).copyWith(
      colorScheme: const ColorScheme.light(
        primary: Colors.green,     // For text selection, etc.
        onPrimary: Colors.white,   // Text on primary color
        surface: Colors.white,     // Background of dialog
        onSurface: Colors.black,   // Default text
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.green, // "Cancel" button
        ),
      ),
    ),
    child: AlertDialog(
      shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
      title: const Text('Delete Event?'),
      content: const Text('Are you sure you want to delete this event?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if(DateTime.now().isBefore(event.startTime)){
            //_deleteComment(comment);
            Navigator.pop(context);
            }
            else{
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Past events cannot be deleted.'),
          backgroundColor: Colors.red,
        ),
      );
            }
          },
          child: const Text('Delete', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  ),
);
            // Navigate to your event editing screen or show a dialog
            // For example:
            // Navigator.push(context, MaterialPageRoute(builder: (_) => EventModifyScreen(event: event,)));
          },
        ),
      ],
    ),
  ),
),

      backgroundColor: Color(0xFFF8F9FB),
      // AppBar(
      //   title: Text('Event Details'),
      //   backgroundColor: event.color ?? Colors.blue,
      // ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: ExpansionPanelList(
            elevation: 1,
            expandedHeaderPadding: EdgeInsets.zero,
            expansionCallback: (index, isExpanded) {
              setState(() {
                if (index == 0) _isGeneralExpanded = !isExpanded;
                if (index == 1) _isTypeExpanded = !isExpanded;
                if (index == 2) _isParticipantsExpanded = !isExpanded;
              });
            },
            children: [
              // --- General Info Panel ---
              ExpansionPanel(
                backgroundColor: Colors.white,
                isExpanded: _isGeneralExpanded,
                canTapOnHeader: true,
                headerBuilder: (_, isOpen) => ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text("Informations générales",
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ),
                body: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(event.title,
                      style: TextStyle(fontWeight: FontWeight.bold),),
                      const SizedBox(height: 4),
                      Text(event.description ?? 'No description provided.'),
                      const SizedBox(height: 12),
                      Divider(color: Colors.grey.shade200,),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.access_time, color: Colors.grey),
                          const SizedBox(width: 8),
                          Text(
                            _formatEventTime(event),
                            style: TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Divider(color: Colors.grey.shade200,),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Icon(Icons.label, color: Colors.grey),
                          const SizedBox(width: 8),
                          Text(
                            event.isAllDay
                                ? "All-day Event"
                                : event.isMultiDay
                                    ? "Multi-day Event"
                                    : "Timed Event",
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                      // if (event.isDone) ...[
                        const SizedBox(height: 12),
                        Divider(color: Colors.grey.shade200,),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.check_circle, color: event.isDone ? Colors.green : Colors.grey),
                          //   AnimatedSwitcher (
                          //     duration: Duration(milliseconds: 700),
                          //  child:DoneButton(initialState: event.isDone),
                          //   ),
                            const SizedBox(width: 8),
                            Text(event.isDone ? "Marked as Done" : "Marked as ongoing",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: event.isDone ? Colors.green : Colors.red)),
                          ],
                        ),
                        const SizedBox(height: 12),
                      ]
                    // ],
                  ),
                ),
              ),

              // --- Event Type Panel ---
              if (event.type == 'Appel vidéo' ||
                  event.type == 'Appel téléphonique' ||
                  event.type == 'Visite sur site')
                ExpansionPanel(
                  backgroundColor: Colors.white,
                  isExpanded: _isTypeExpanded,
                  canTapOnHeader: true,
                  headerBuilder: (_, isOpen) => ListTile(
                    leading: Icon(Icons.category_outlined),
                    title: Text("Type d'événement",
                        style: TextStyle(fontWeight: FontWeight.w600)),
                  ),
                  body: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 10),
                    child: Row(
                      children: [
                        Icon(
                          event.type == 'Appel vidéo'
                              ? Icons.videocam
                              : event.type == 'Appel téléphonique'
                                  ? Icons.phone
                                  : Icons.location_on,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _capitalize(event.type),
                          style: TextStyle(fontSize: 16),
                        ),
                        Spacer(),
                        IconButton(
                          icon: 

        Lottie.asset(
  'assets/animations/arrow.json',
  width: 60,
  height: 60,
  repeat: true,
),
                          // Icon(Icons.arrow_circle_right_outlined,
                          //     color: const Color(0xFF4CAF50)),
                          onPressed: () {
                            if (event.type == 'Appel vidéo') {
                              _launchURL(context, 'https://meet.google.com/');
                            } else if (event.type == 'Appel téléphonique') {
                              _launchURL(context, 'tel:+212600000000');
                            } else if (event.type == 'Visite sur site') {
                               if (FloatingTimerController().isRunning) {
                              showCheckInDialog(context, true);
                               }
                               else{
                                showCheckInDialog(context, false);
                               }
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),

              // --- Participants Panel ---
              ExpansionPanel(
                backgroundColor: Colors.white,
                isExpanded: _isParticipantsExpanded,
                canTapOnHeader: true,
                headerBuilder: (_, isOpen) => ListTile(
                  leading: Icon(Icons.group_outlined),
                  title: Text("Participants",
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ),
                body: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 10),
                  child: Column(
                    children: [
                      if (participants != null && participants.isNotEmpty)
                        ...participants.map((contact) => Column(
                              children: [
                                ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: CircleAvatar(
                                    child: Text(contact.name[0]),
                                  ),
                                  title: Text(contact.name),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => ContactDetailsPage(
                                            contact: contact),
                                      ),
                                    );
                                  },
                                ),
                                if (contact != participants.last)
                                  Divider(height: 1, color: Colors.grey.shade300),
                              ],
                            ))
                      else
                        Text('No participants assigned.',
                            style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  String _formatEventTime(CustomEvent event) {
    final start = event.startTime;
    final end = event.endTime;
    return "${_formatDateTime(start)} - ${_formatDateTime(end)}";
  }

  String _formatDateTime(DateTime dt) {
    return "${dt.day}/${dt.month}/${dt.year} "
        "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
  }
  void _launchURL(BuildContext context, String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Could not launch $url')),
    );
  }
}

String _capitalize(String input) {
  if (input.isEmpty) return input;
  return input[0].toUpperCase() + input.substring(1);
}

}


class DoneButton extends StatefulWidget {
  final bool initialState;

  const DoneButton({Key? key, required this.initialState}) : super(key: key);

  @override
  State<DoneButton> createState() => _DoneButtonState();
}

class _DoneButtonState extends State<DoneButton> {
  late bool isDone;

  @override
  void initState() {
    super.initState();
    isDone = widget.initialState;
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        Icons.check_circle,
        color: isDone ? Colors.green : Colors.grey,
      ),
      onPressed: () {
        setState(() {
          isDone = !isDone;
        });
      },
    );
  }
}



                //         AnimatedToggleSwitch<bool>.dual(
                //   current: positive,
                //   first: false,
                //   second: true,
                //   spacing: 50.0,
                //   style: const ToggleStyle(
                //     borderColor: Colors.transparent,
                //     boxShadow: [
                //       BoxShadow(
                //         color: Colors.black26,
                //         spreadRadius: 1,
                //         blurRadius: 2,
                //         offset: Offset(0, 1.5),
                //       ),
                //     ],
                //   ),
                //   borderWidth: 5.0,
                //   height: 55,
                //   onChanged: (b) => setState(() => positive = b),
                //   styleBuilder: (b) => ToggleStyle(
                //       indicatorColor: b ? Colors.red : Colors.green),
                //   iconBuilder: (value) => value
                //       ? const Icon(Icons.coronavirus_rounded)
                //       : const Icon(Icons.tag_faces_rounded),
                //   textBuilder: (value) => value
                //       ? const Center(child: Text('Oh no...'))
                //       : const Center(child: Text('Nice :)')),
                // ),
              
//                         LiteRollingSwitch(
//     //initial value
//     value: true,
//     textOn: 'check-in',
//     textOff: 'check-in',
//     colorOn: Colors.greenAccent[700],
//     colorOff: Colors.grey,
//     iconOn: Icons.done,
//     iconOff: Icons.remove_circle_outline,
//     textSize: 16.0,
//     onChanged: (bool state) {
//        if (event.type == 'Appel vidéo') {
//                               _launchURL(context, 'https://meet.google.com/');
//                             } else if (event.type == 'Appel téléphonique') {
//                               _launchURL(context, 'tel:+212600000000');
//                             } else if (event.type == 'Visite sur site') {
//                                if (FloatingTimerController().isRunning) {
//                               showCheckInDialog(context, true);
//                                }
//                                else{
//                                 showCheckInDialog(context, false);
//                                }
//                             }
//     },
// ),


//                         RiveAnimatedIcon(
//     riveIcon: RiveIcon.sliderHorizontal,
//     width: 50,
//     height: 50,
//     color: Colors.green,
//     strokeWidth: 3,
//     loopAnimation: false,
//     onTap: (){
//       if (event.type == 'Appel vidéo') {
//                               _launchURL(context, 'https://meet.google.com/');
//                             } else if (event.type == 'Appel téléphonique') {
//                               _launchURL(context, 'tel:+212600000000');
//                             } else if (event.type == 'Visite sur site') {
//                                if (FloatingTimerController().isRunning) {
//                               showCheckInDialog(context, true);
//                                }
//                                else{
//                                 showCheckInDialog(context, false);
//                                }
//                             }
//     },
//     onHover: (value){}                          
// ),
        //                    AnimateIcon(
        //     key: UniqueKey(),
        //     onTap: () {
        //        if (event.type == 'Appel vidéo') {
        //                       _launchURL(context, 'https://meet.google.com/');
        //                     } else if (event.type == 'Appel téléphonique') {
        //                       _launchURL(context, 'tel:+212600000000');
        //                     } else if (event.type == 'Visite sur site') {
        //                        if (FloatingTimerController().isRunning) {
        //                       showCheckInDialog(context, true);
        //                        }
        //                        else{
        //                         showCheckInDialog(context, false);
        //                        }
        //                     }
        //     },
        //     iconType: IconType.continueAnimation,
        //     height: 70,
        //     width: 70,
        //     color: Color.fromRGBO(
        //         Random.secure().nextInt(255),
        //         Random.secure().nextInt(255),
        //         Random.secure().nextInt(255),
        //         1),
        //     animateIcon: AnimateIcons.menuArrow,
        // ), 


        //       body: Padding(
//         padding: const EdgeInsets.all(20.0),
//         child: ListView(
//           children: [
//             // Title
//             Text(
//               event.summary,
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),

//             const SizedBox(height: 16),

//             // Description
//             Text(
//               event.description ?? 'No description provided.',
//               style: TextStyle(fontSize: 16),
//             ),

//             const SizedBox(height: 24),

//             // Time
//             Row(
//               children: [
//                 Icon(Icons.access_time, color: Colors.grey),
//                 const SizedBox(width: 8),
//                 Text(
//                   _formatEventTime(event),
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 16),

//             // Tags
//             Row(
//               children: [
//                 Icon(Icons.label, color: Colors.grey),
//                 const SizedBox(width: 8),
//                 Text(
//                   event.isAllDay
//                       ? "All-day Event"
//                       : event.isMultiDay
//                           ? "Multi-day Event"
//                           : "Timed Event",
//                   style: TextStyle(fontSize: 16),
//                 ),
//               ],
//             ),

//             if (event.isDone) ...[
//               const SizedBox(height: 24),
//               Row(
//                 children: [
//                   Icon(Icons.check_circle, color: Colors.green),
//                   const SizedBox(width: 8),
//                   Text(
//                     "Marked as Done",
//                     style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                         color: Colors.green),
//                   ),
//                 ],
//               ),
//             ],
// const SizedBox(height: 24),
// //  Divider(height: 1, color: Colors.grey.shade300),
// //  const SizedBox(height: 24),
// // Event Type Section
// if (event.type == 'Appel vidéo' ||
//     event.type == 'Appel téléphonique' ||
//     event.type == 'Visite sur site') ...[
//   Text(
//     'Type d\'événement',
//     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//   ),
//   const SizedBox(height: 10),

//   Row(
//     children: [
//       Icon(
//         event.type == 'Appel vidéo'
//             ? Icons.videocam
//             : event.type == 'Appel téléphonique'
//                 ? Icons.phone
//                 : Icons.location_on,
//         color: Colors.grey,
//       ),
//       const SizedBox(width: 8),
//       Text(
//         _capitalize(event.type),
//         style: TextStyle(fontSize: 16),
//       ),
//       Spacer(),
//        IconButton(
//               // onPressed: event.type == 'Appel vidéo'
//               // ? : event.type == 'Appel téléphonique' ? : ,
//              icon: const Icon(
//                 Icons.arrow_circle_right_outlined,
//                 // style: TextStyle(
//                   color: Colors.grey,//Color(0xFF3FAE2A),
//                   // fontWeight: FontWeight.bold,
//                 ),
//               // ),
//             // ),
//       // ElevatedButton.icon(
//       //   style: ElevatedButton.styleFrom(
//       //     backgroundColor: Colors.green,
//       //   ),
//       //   icon: Icon(
//       //     event.type == 'Appel vidéo'
//       //         ? Icons.videocam
//       //         : event.type == 'Appel téléphonique'
//       //             ? Icons.phone
//       //             : Icons.map,
//       //             color: Colors.white,
//       //   ),
//       //   label: Text(
//       //     event.type == 'Appel vidéo'
//       //         ? 'Rejoindre'
//       //         : event.type == 'Appel téléphonique'
//       //             ? 'Appeler'
//       //             : 'Localiser',
//       //   ),
//         onPressed: () {
//           if (event.type == 'Appel vidéo') {
//             // Replace with your Google Meet URL
//             _launchURL(context, 'https://meet.google.com/');
//           } else if (event.type == 'Appel téléphonique') {
//             // Replace with a participant phone number or dynamic logic
//             _launchURL(context, 'tel:+212600000000');
//           } else if (event.type == 'Visite sur site') {
//             // Replace with a dynamic address if needed
            
//            showCheckInDialog(context);
//           }
//         },
//       ),
//     ],
//   ),
// ],

//             const SizedBox(height: 32),
// // Divider(height: 1, color: Colors.grey.shade300),
// // const SizedBox(height: 32),
//             // Participants Section
//             Text(
//               'Participants',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 10),

//             if (participants != null && participants.isNotEmpty)
//   ...participants.map((contact) => ListTile(
//         leading: CircleAvatar(
//           child: Text(contact.name[0]),
//         ),
//         title: Text(contact.name),
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => ContactDetailsPage(contact: contact),
//             ),
//           );
//         },
//       ))

//             else
//               Text(
//                 'No participants assigned.',
//                 style: TextStyle(color: Colors.grey),
//               ),
//           ],
//         ),
//       ),
//     );
//   }


 // late final AnimationController _controller;
  //  @override
  // void initState() {
  //   _controller = AnimationController(vsync: this);
  //   super.initState();
  // }
  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }