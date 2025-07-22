import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/portfeuille/models/entreprise.dart';
import 'package:prospectra/screens/menu/portfeuille/pages/details.dart';
import 'package:prospectra/screens/menu/portfeuille/pages/details_new.dart';
import 'package:flutter_initicon/flutter_initicon.dart';

class ContactCard extends StatelessWidget {
   final Entreprise entreprise;

  const ContactCard({super.key, required this.entreprise});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: 
      Padding(
        padding: const EdgeInsets.all(15),
    //     child: SingleChildScrollView(
    //       child: ExpansionPanelList(
    //         elevation: 1,
    //         expandedHeaderPadding: EdgeInsets.zero,
    //         children: [
    //           // --- General Info Panel ---
    //           ExpansionPanel(
    //             backgroundColor: Colors.white,
    //             isExpanded: true,
    //             canTapOnHeader: true,
    //             headerBuilder: (_, isOpen) => ListTile(
    //               leading: Icon(Icons.info_outline),
    //               title: Text("Informations générales",
    //                   style: TextStyle(fontWeight: FontWeight.w600)),
    //             ),
    //             body:  Padding(
    //               padding: const EdgeInsets.symmetric(
    //                   horizontal: 16.0, vertical: 10),
    //               child: 
    //             Column(
    //         mainAxisSize: MainAxisSize.min,
    //         children: [
    //                       Row(
    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //             children: [
    //               const Text(
    //                 'Contact information',
    //                 style: TextStyle(fontWeight: FontWeight.bold),
    //               ),
    //               TextButton(
    //                 onPressed: () {Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) => EntrepriseDetailsPage(entreprise: entreprise,),
    //   ),
    // );},
    //                 child: const Text('Voir Détails', style: TextStyle(color:Colors.green,)),
    //               ),
    //             ],
    //           ),
    //           const SizedBox(height: 12),

    //           // Profile row
    //           Row(
    //             children: [
    //               const CircleAvatar(
    //                 radius: 25,
    //                 backgroundImage: AssetImage('assets/images/entreprise.png'), // Replace with actual asset
    //               ),
    //               const SizedBox(width: 12),
    //               Expanded(
    //                 child: Column(
    //                   crossAxisAlignment: CrossAxisAlignment.start,
    //                   children: [
    //                     Text(
    //                       entreprise.name,
    //                       style: const TextStyle(
    //                         fontWeight: FontWeight.bold,
    //                         fontSize: 16,
    //                       ),
    //                     ),
    //                     const Text('Taille de l\'Entreprise'),
    //                   ],
    //                 ),
    //               ),
    //             ],
    //           ),
    //           const SizedBox(height: 20),

    //           // Info items
    //           _infoRow(Icons.note_outlined, 'Forme Juridique'),
    //           _infoRow(Icons.category_outlined, 'Catégorie'),
    //           _infoRow(Icons.work_outline, 'Secteur d\'Activité'),
    //           _infoRow(Icons.info_outline, 'Statut'),
    //         ],
    //       ),
    //             ),
    //           ),

    //         ],),
    //     ),
    //   ),
      child:Card(
        margin: EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        color: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        elevation: 1,
        child: Container(
          // width: 350,
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header with "Contact information" and "View Profile"
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
    //               const Text(
    //                 'Contact information',
    //                 style: TextStyle(fontWeight: FontWeight.bold),
    //               ),
    //               TextButton(
    //                 onPressed: () {Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) => EntrepriseDetailsPage(entreprise: entreprise,),
    //   ),
    // );},
    //                 child: const Text('Voir Détails', style: TextStyle(color:Colors.green,)),
    //               ),
    //             ],
    //           ),
    //           const SizedBox(height: 12),

              // Profile row
              Row(
                children: [
                  Initicon(
                text: entreprise.name,
                size: 50,
                style: TextStyle(fontSize: 16,),
                backgroundColor: Colors.green,
              ),
                  // const CircleAvatar(
                  //   radius: 25,
                  //   backgroundImage: AssetImage('assets/images/entreprise.png'), // Replace with actual asset
                  // ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entreprise.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const Text('Taille de l\'Entreprise'),
                      ],
                    ),
                  ),
                   IconButton(
                    onPressed: () {
                      Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EntrepriseDetailsPage2(entreprise: entreprise,),
      ),
    );
                    },
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Info items
              _infoRow(Icons.note_outlined, 'Forme Juridique'),
              _infoRow(Icons.category_outlined, 'Catégorie'),
              _infoRow(Icons.work_outline, 'Secteur d\'Activité'),
              _infoRow(Icons.info_outline, 'Statut'),
            ],
          ),
        ),
      ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[700]),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
