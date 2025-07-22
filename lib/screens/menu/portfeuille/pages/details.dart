import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/comments/comment.dart';
import 'package:prospectra/screens/menu/comments/commentTree.dart';
import 'package:prospectra/screens/menu/comments/comments.dart';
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

class EntrepriseDetailsPage extends StatelessWidget {
  final Entreprise entreprise;

  EntrepriseDetailsPage({Key? key, required this.entreprise}) : super(key: key);

Future<void> _sendSMS(BuildContext context,String phoneNumber) async {
  final Uri smsUri = Uri(scheme: 'sms', path: phoneNumber);
  if (await launchUrl(smsUri)) {
    // await launchUrl(smsUri);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Got it')),
              );
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('erreur')),
              );
  }
}
Future<void> _call(BuildContext context,String phoneNumber)  async {
  final Uri phoneUri = Uri(scheme: 'tel', path: phoneNumber);
  if (await launchUrl(phoneUri)) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Got it')),
              );
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('erreur')),
              );
  }
}
Future<void> _openGoogleMeet(BuildContext context,) async {
  final Uri meetUri = Uri.parse('https://meet.google.com');

  if (await launchUrl(meetUri, mode: LaunchMode.externalApplication)) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Got it')),
              );
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('erreur')),
              );
  }
}
Future<void> openWebsite(BuildContext context,String url) async {
  if (!url.startsWith('http')) {
    url = 'https://$url';
  }

  final Uri websiteUri = Uri.parse(url);

  if (await launchUrl(websiteUri, mode: LaunchMode.externalApplication)) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Got it')),
              );
  } else {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('erreur')),
              );
  }
}  

  @override
  Widget build(BuildContext context) {
    final String name = "${entreprise.name}";
    
  final Map<String, String> phoneNumbers = 
    {'number': '${entreprise.phone}', 'label': 'Mobile'};
    




    return Scaffold(
      backgroundColor: Color(0xFFF8F9FB),
      appBar: AppBar(
        title: Text(""),
        actions: [
          IconButton(icon: Icon(Icons.edit), onPressed: () {
            if(entreprise.state=="prospect")
            {
             
            Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ModifEntrepriseProspect(),
      ),
    );
    }else if(entreprise.state=="client")
    {

 Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ModifEntrepriseClient(),
      ),
    );
    }
          }),
          IconButton(icon: Icon(Icons.comment_outlined), onPressed: () {Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CommentPage(),
      ),
    );}),

        ],
        backgroundColor: Color.fromRGBO(248, 249, 251, 1),
        elevation: 0,
      ),
      body: Column(
        children: [
          SizedBox(height: 30,),
          Initicon(
                text: name,
                size: 100,
                style: TextStyle(fontSize: 30,),
                backgroundColor: Colors.green,
              ),
          SizedBox(height: 25),
          Text(name, style: TextStyle(fontSize: 18)),
         
          SizedBox(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildAction(Icons.change_circle_outlined, "Etat",
              onTap:() {
                Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EtatEntreprise(),
      ),
    );
              }),
              _buildAction(Icons.email, "Email",
             
              onTap:(){
               
                Navigator.push(context,  MaterialPageRoute(builder: (context) => (ComposeEmailScreen(email:entreprise.email))),);
                }
              ),
              _buildAction(Icons.calendar_month_outlined, "Calendrier",
              onTap:(){
                Navigator.push(context,  MaterialPageRoute(builder: (context) => (CalendarHomePage()),),);
              }),
            ],
          ),
          SizedBox(height: 30),
          _buildSectionTitle("Interlocuteurs"),
          _buildContact(context,entreprise),
          SizedBox(height: 30),
          _buildSectionTitle("Détails de l'entreprise"),
          ListTile(
            leading: Icon(Icons.location_pin),
            title: Text(entreprise.address),
          ),
          ListTile(
            leading: Icon(Icons.change_circle_outlined),
            title: Text(entreprise.state),
          ),
        ],
      ),
    );
  }

  Widget _buildAction(IconData icon, String label, {bool enabled = true, VoidCallback? onTap}) {
    return Column(
      children: [
        InkWell(
        onTap: enabled ? onTap : null, // Only clickable if enabled
        child : CircleAvatar(
          radius: 25,
          backgroundColor: enabled ? Colors.blue[50] : Colors.grey[300],
          child: Icon(icon, color: enabled ? Colors.black87 : Colors.grey),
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
      child: Text(title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    );
  }

  Widget _buildPhone(BuildContext context,Map<String, String> numbers) {
    return
          ListTile(
          leading: Icon(Icons.phone),
          title: Text(numbers['number']!),
          subtitle: Text(numbers['label']!),
          trailing:  InkWell(
        onTap: (){_sendSMS(context, numbers['number']!);}, // Only clickable if enabled
        child :Icon(Icons.message),),
    );
  }
  Widget _buildContact(BuildContext context,Entreprise entreprise) {
    return
          ListTile(
          leading: Icon(Icons.person),
          title: Text("${entreprise.contact.name} ${entreprise.contact.surname}"),
          // subtitle: Text(numbers['label']!),
          trailing:  InkWell(
        onTap: (){
          Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ContactDetailsPage(contact: entreprise.contact,),
      ),
    );
          }, // Only clickable if enabled
        child :Icon(Icons.info_outline),),
        // ),
    );
  }
}



//           IconButton(icon: Icon(Icons.delete), onPressed: () {
//             showDialog(
//   context: context,
//   builder: (context) => Theme(
//     data: Theme.of(context).copyWith(
//       colorScheme: const ColorScheme.light(
//         primary: Colors.green,     // For text selection, etc.
//         onPrimary: Colors.white,   // Text on primary color
//         surface: Colors.white,     // Background of dialog
//         onSurface: Colors.black,   // Default text
//       ),
//       textButtonTheme: TextButtonThemeData(
//         style: TextButton.styleFrom(
//           foregroundColor: Colors.green, // "Cancel" button
//         ),
//       ),
//     ),
//     child: AlertDialog(
//       shape: RoundedRectangleBorder(
//      borderRadius: BorderRadius.all(
//         Radius.circular(8),
//      ),
//    ),
//       title: Text(entreprise.state=="client"?'Delete Client?':'Delete Prospect?'),
//       content: Text(entreprise.state=="client"?'Are you sure you want to delete this client?':'Are you sure you want to delete this prospect?'),
//       actions: [
//         TextButton(
//           onPressed: () => Navigator.pop(context),
//           child: const Text('Cancel'),
//         ),
//         TextButton(
//           onPressed: () {
//             // _deleteComment(comment);
//             Navigator.pop(context);
//           },
//           child: const Text('Delete', style: TextStyle(color: Colors.red)),
//         ),
//       ],
//     ),
//   ),
// );
//           }),

 // await launchUrl(websiteUri, mode: LaunchMode.externalApplication);

 // await launchUrl(meetUri, mode: LaunchMode.externalApplication);

// {'number': '0674 40 69 78', 'label': 'Mobile · Option par défaut'},;

  // leading: IconButton(
        //   icon: Icon(Icons.arrow_back),
        //   onPressed: () {},
        // ),

  // CircleAvatar(
          //   radius: 50,
          //   backgroundColor: Colors.green,
          //   child: Text(
          //     name[0],
          //     style: TextStyle(fontSize: 50, color: Colors.white),
          //   ),
          // ),