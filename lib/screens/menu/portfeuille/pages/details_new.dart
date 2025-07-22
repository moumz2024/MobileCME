import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/comments/commentTree.dart';
import 'package:prospectra/screens/menu/comments/pages/comments_page.dart';
import '../models/entreprise.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../contacts/pages/details.dart';
import '../../../forms/CompanyState.dart';
import '../../../forms/EditProspect.dart';
import '../../../forms/EditClient.dart';
import '../../mail/mail.dart';
import '../../calendar/calendar.dart';

class EntrepriseDetailsPage2 extends StatefulWidget {
  final Entreprise entreprise;

  EntrepriseDetailsPage2({Key? key, required this.entreprise}) : super(key: key);

  @override
  State<EntrepriseDetailsPage2> createState() => _EntrepriseDetailsPageState();
}

class _EntrepriseDetailsPageState extends State<EntrepriseDetailsPage2> {
  int _selectedTabIndex = 0;
  final PageController _pageController = PageController();
  final List<String> tabs = ['Infos', 'Interlocuteurs', 'Rendez-Vous', 'Appels', 'Historique'];
  List<String> availableOffers = ['Offre A', 'Offre B', 'Offre C', 'Offre D'];
late List<String> selectedOffers;

final ScrollController _scrollController = ScrollController();
  bool _showLeftArrow = false;
  bool _showRightArrow = false;
  final double tabWidth = 120;
  

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateArrowVisibility);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateArrowVisibility());

    // Add dynamic tab if criteria match
  if ((widget.entreprise.state == "prospect" &&
      widget.entreprise.status.toLowerCase() == "intéressé") || (widget.entreprise.state == "client")) {
    tabs.add('Offres');
  }

selectedOffers = List<String>.from(widget.entreprise.offres); // copy to local list

  }

  void _updateArrowVisibility() {
    setState(() {
      _showLeftArrow = _scrollController.offset > 0;
      _showRightArrow = _scrollController.offset < _scrollController.position.maxScrollExtent;
    });
  }

 void _scrollLeft() {
  final double newOffset = (_scrollController.offset - MediaQuery.of(context).size.width)
      .clamp(0.0, _scrollController.position.maxScrollExtent);
  _scrollController.animateTo(
    newOffset,
    duration: Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

void _scrollRight() {
  final double newOffset = (_scrollController.offset + MediaQuery.of(context).size.width)
      .clamp(0.0, _scrollController.position.maxScrollExtent);
  _scrollController.animateTo(
    newOffset,
    duration: Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}


  Future<void> _sendSMS(String phoneNumber) async {
    final Uri smsUri = Uri(scheme: 'sms', path: phoneNumber);
    if (!await launchUrl(smsUri)) {
      _showSnackBar('Erreur');
    } else {
      _showSnackBar('Got it');
    }
  }

  Future<void> _call(String phoneNumber) async {
    final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
    if (!await launchUrl(phoneUri)) {
      _showSnackBar('Erreur');
    } else {
      _showSnackBar('Got it');
    }
  }

  Future<void> _openGoogleMeet() async {
    final Uri meetUri = Uri.parse('https://meet.google.com');
    if (!await launchUrl(meetUri, mode: LaunchMode.externalApplication)) {
      _showSnackBar('Erreur');
    } else {
      _showSnackBar('Got it');
    }
  }

  Future<void> openWebsite(String url) async {
    if (!url.startsWith('http')) {
      url = 'https://$url';
    }
    final Uri websiteUri = Uri.parse(url);
    if (!await launchUrl(websiteUri, mode: LaunchMode.externalApplication)) {
      _showSnackBar('Erreur');
    } else {
      _showSnackBar('Got it');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final entreprise = widget.entreprise;
    final name = entreprise.name;

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FB),
      appBar: AppBar(
        title: Text(""),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () {
              if (entreprise.state == "prospect") {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ModifEntrepriseProspect()));
              } else if (entreprise.state == "client") {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ModifEntrepriseClient()));
              }
            },
          ),
          IconButton(
            icon: Icon(Icons.comment_outlined),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => CommentPage()));
            },
          ),
          IconButton(
            icon: Icon(Icons.change_circle_outlined),
            onPressed: () {
             Navigator.push(context, MaterialPageRoute(builder: (_) => EtatEntreprise()));
            },
          ),
          IconButton(
            icon: Icon(Icons.email),
            onPressed: () {
             Navigator.push(context, MaterialPageRoute(builder: (_) => ComposeEmailScreen(email: entreprise.email)));
            },
          ),
        ],
        backgroundColor: Color(0xFFF8F9FB),
        elevation: 0,
      ),
      floatingActionButton: _selectedTabIndex == tabs.indexOf('Offres')
      ? FloatingActionButton(
          onPressed: _showOfferDialog,
          backgroundColor: Colors.green,
          child: Icon(Icons.add, color: Colors.white,),
        )
      : null,
      body: Column(
        children: [
          SizedBox(height: 30),
          Initicon(
            text: name.substring(0, 1).toUpperCase(),
            size: 100,
            style: TextStyle(fontSize: 30),
            backgroundColor: Colors.green,
          ),
          SizedBox(height: 25),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
          child:Text(name, style: TextStyle(fontSize: 18), textAlign: TextAlign.center),
          ),
          SizedBox(height: 30),
          _buildTabMenu(),
          SizedBox(height: 20),
          Expanded(child: _buildPageView()),
        ],
      ),
    );
  }
Widget _buildTabMenu() {
  return Container(
    color: const Color.fromARGB(0, 255, 255, 255),
    height: 55,
    child: SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _selectedTabIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedTabIndex = index;
              });
              _pageController.animateToPage(
                index,
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );

              // Auto-scroll to center the tapped item
              double screenWidth = MediaQuery.of(context).size.width;
              double targetScrollOffset =
                  (tabWidth * index + tabWidth / 2) - (screenWidth / 2);
              _scrollController.animateTo(
                targetScrollOffset.clamp(
                  _scrollController.position.minScrollExtent,
                  _scrollController.position.maxScrollExtent,
                ),
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            },
            child: Container(
              width: tabWidth,
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 12),
                  Text(
                    tabs[index],
                    style: TextStyle(
                      color: isSelected ? Color(0xFF00C569) : Colors.black54,
                      fontWeight:
                          isSelected ? FontWeight.bold : FontWeight.normal,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Container(
                    height: 3,
                    width: tabWidth,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Color(0xFF00C569)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    ),
  );
}

Widget _buildPageView() {
  final entreprise = widget.entreprise;

  List<Widget> pages = [
    ListView(
      children: [
        _buildSectionTitle("Détails de l'entreprise"),
        ListTile(
          leading: Icon(Icons.location_pin),
          title: Text(entreprise.address),
        ),
        ListTile(
          leading: Icon(Icons.change_circle_outlined),
          title: Text(entreprise.state),
        ),
        if (entreprise.state == "prospect")
          ListTile(
            leading: Icon(Icons.flag),
            title: Text('Statut : ${entreprise.status}'),
          ),
          if (entreprise.state == "prospect" && entreprise.status.toLowerCase() != "intéressé")
  ListTile(
    leading: Icon(Icons.info_outline),
    title: Text('Motif : ${entreprise.motif ?? "Non spécifié"}'),
    trailing: IconButton(
      icon: Icon(Icons.edit),
      onPressed: _editMotif,
    ),
  ),


      ],
    ),
    ListView(
      children: [
        _buildSectionTitle("Interlocuteurs"),
        _buildContact(entreprise),
      ],
    ),
    Center(child: Text('Liste des rendez-vous')),
    Center(child: Text('Historique des appels')),
    Center(child: Text('Historique complet')),
  ];

  // Add offres page if applicable
  if ((entreprise.state == "prospect" &&
      entreprise.status.toLowerCase() == "intéressé") || (entreprise.state == "client")) {
    pages.add(_buildOffresPage());
  }


  return PageView(
    controller: _pageController,
    onPageChanged: (index) {
      setState(() {
        _selectedTabIndex = index;
      });
    },
    children: pages,
  );
}

void _editMotif() {
  final TextEditingController controller = TextEditingController(text: widget.entreprise.motif ?? "");
showDialog(
  context: context,
  builder: (context) {
    return Theme(
      data: Theme.of(context).copyWith(
        colorScheme: Theme.of(context).colorScheme.copyWith(
          primary: Colors.green, // Cursor, focused border, etc.
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: Colors.green,
          selectionColor: Colors.green.shade100,
          selectionHandleColor: Colors.green,
        ),
      ),
      child: AlertDialog(
        backgroundColor: Colors.white,
        title: Text("Modifier le motif"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        content: TextField(
          controller: controller,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: "Entrez le motif",
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            child: Text("Annuler", style: TextStyle(color: Colors.green)),
            onPressed: () => Navigator.of(context).pop(),
          ),
          TextButton(
            child: Text("Enregistrer", style: TextStyle(color: Colors.green)),
            onPressed: () {
              setState(() {
                widget.entreprise.motif = controller.text.trim();
              });
              Navigator.of(context).pop();
              _showSnackBar("Motif mis à jour");
            },
          ),
        ],
      ),
    );
  },
);

}


Widget _buildOffresPage() {
  return ListView(
    children: [
      _buildSectionTitle("Offres"),
      if (selectedOffers.isEmpty)
        ListTile(title: Text("Aucune offre sélectionnée.")),
      ...selectedOffers.map((offer) => ListTile(
            leading: Icon(Icons.local_offer),
            title: Text(offer),
            subtitle: Text("Détails de l'$offer"),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                setState(() {
                  selectedOffers.remove(offer);
                  widget.entreprise.offres.remove(offer); // keep model in sync
                });
              },
            ),
          )),
    ],
  );
}

void _showOfferDialog() {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: Colors.white,
        title: Text("Ajouter une offre"),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // Customize this value
        ),
        content: Container(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: availableOffers.map((offer) {
              final alreadyAdded = selectedOffers.contains(offer);
              return ListTile(
                title: Text(offer),
                trailing: alreadyAdded
                    ? Icon(Icons.check, color: Colors.grey)
                    : null,
                onTap: alreadyAdded
                    ? null
                    : () {
                        setState(() {
                          selectedOffers.add(offer);
                          widget.entreprise.offres.add(offer);
                        });
                        Navigator.pop(context);
                      },
              );
            }).toList(),
          ),
        ),
      );
    },
  );
}


  Widget _buildAction(IconData icon, String label, {VoidCallback? onTap}) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: CircleAvatar(
            radius: 25,
            backgroundColor: Colors.blue[50],
            child: Icon(icon, color: Colors.black87),
          ),
        ),
        SizedBox(height: 5),
        Text(label),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.centerLeft,
      child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  Widget _buildContact(Entreprise entreprise) {
    return ListTile(
      leading: Icon(Icons.person),
      title: Text("${entreprise.contact.name} ${entreprise.contact.surname}"),
      trailing: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => ContactDetailsPage(contact: entreprise.contact)));
        },
        child: Icon(Icons.info_outline),
      ),
    );
  }
}





// Widget _buildOffresPage() {
//   return ListView(
//     children: [
//       _buildSectionTitle("Offres"),
//       // Replace with your actual offer widgets
//       ListTile(
//         leading: Icon(Icons.local_offer),
//         title: Text("Offre A"),
//         subtitle: Text("Détails de l'offre A"),
//       ),
//       ListTile(
//         leading: Icon(Icons.local_offer),
//         title: Text("Offre B"),
//         subtitle: Text("Détails de l'offre B"),
//       ),
//     ],
//   );
// }


  // Widget _buildPageView() {
  //   final entreprise = widget.entreprise;

  //   return PageView(
  //     controller: _pageController,
  //     onPageChanged: (index) {
  //       setState(() {
  //         _selectedTabIndex = index;
  //       });
  //     },
  //     children: [
  //       ListView(
  //         children: [
  //           _buildSectionTitle("Détails de l'entreprise"),
  //           ListTile(
  //             leading: Icon(Icons.location_pin),
  //             title: Text(entreprise.address),
  //           ),
  //           ListTile(
  //             leading: Icon(Icons.change_circle_outlined),
  //             title: Text(entreprise.state),
  //           ),
  //         ],
  //       ),
  //       ListView(
  //         children: [
  //           _buildSectionTitle("Interlocuteurs"),
  //           _buildContact(entreprise),
  //         ],
  //       ),
  //       Center(child: Text('Liste des rendez-vous')),
  //       Center(child: Text('Historique des appels')),
  //       Center(child: Text('Historique complet')),
  //     ],
  //   );
  // }


// Widget _buildTabMenu() {
//   return Container(
//     height: 50,
//     color: Colors.green,//Color(0xFF6A7C4F), // Olive green like the image
//     child: Row(
//       children: List.generate(tabs.length, (index) {
//         final isSelected = _selectedTabIndex == index;
//         return Expanded(
//           child: InkWell(
//             onTap: () {
//               setState(() {
//                 _selectedTabIndex = index;
//               });
//               _pageController.animateToPage(
//                 index,
//                 duration: Duration(milliseconds: 300),
//                 curve: Curves.easeInOut,
//               );
//             },
//             child: Container(
//               alignment: Alignment.center,
//               decoration: BoxDecoration(
//                 border: isSelected
//                     ? Border(
//                         bottom: BorderSide(
//                           color: Colors.white,
//                           width: 4,
//                         ),
//                       )
//                     : null,
//               ),
//               child: Text(
//                 tabs[index],
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//           ),
//         );
//       }),
//     ),
//   );
// }

  // Widget _buildTabMenu() {
  //   return Container(
  //     height: 50,
  //     child: ListView.builder(
  //       scrollDirection: Axis.horizontal,
  //       padding: EdgeInsets.symmetric(horizontal: 8),
  //       itemCount: tabs.length,
  //       itemBuilder: (context, index) {
  //         final isSelected = _selectedTabIndex == index;
  //         return GestureDetector(
  //           onTap: () {
  //             setState(() {
  //               _selectedTabIndex = index;
  //             });
  //             _pageController.animateToPage(
  //               index,
  //               duration: Duration(milliseconds: 300),
  //               curve: Curves.easeInOut,
  //             );
  //           },
  //           child: Padding(
  //             padding: const EdgeInsets.symmetric(horizontal: 12),
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Text(
  //                   tabs[index],
  //                   style: TextStyle(
  //                     fontSize: 16,
  //                     color: isSelected ? Colors.blue : Colors.grey[700],
  //                     fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
  //                   ),
  //                 ),
  //                 SizedBox(height: 4),
  //                 AnimatedContainer(
  //                   duration: Duration(milliseconds: 200),
  //                   height: 3,
  //                   width: isSelected ? 30 : 0,
  //                   decoration: BoxDecoration(
  //                     color: Colors.blue,
  //                     borderRadius: BorderRadius.circular(2),
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       },
  //     ),
  //   );
  // }


 // IconButton(
          //   icon: Icon(Icons.history),
          //   onPressed: () {
          //   //  Navigator.push(context, MaterialPageRoute(builder: (_) => ComposeEmailScreen(email: entreprise.email)));
          //   },
          // ),
          // IconButton(
          //   icon: Icon(Icons.call_made),
          //   onPressed: () {
          //   //  Navigator.push(context, MaterialPageRoute(builder: (_) => ComposeEmailScreen(email: entreprise.email)));
          //   },
          // ),



            // SizedBox(height: 25),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          //   children: [
          //     _buildAction(Icons.change_circle_outlined, "Etat", onTap: () {
          //       Navigator.push(context, MaterialPageRoute(builder: (_) => EtatEntreprise()));
          //     }),
          //     _buildAction(Icons.email, "Email", onTap: () {
          //       Navigator.push(context, MaterialPageRoute(builder: (_) => ComposeEmailScreen(email: entreprise.email)));
          //     }),
          //     _buildAction(Icons.calendar_month_outlined, "Calendrier", onTap: () {
          //       Navigator.push(context, MaterialPageRoute(builder: (_) => CalendarHomePage()));
          //     }),
          //   ],
          // ),