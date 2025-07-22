import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../pages/singlecontact_page.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:url_launcher/url_launcher.dart';


class ContactRow extends StatelessWidget {
  final Contact contact;

  const ContactRow({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      // onTap: () {
      //   Navigator.push(
      //     context,
      //     MaterialPageRoute(
      //       builder: (context) => SingleContactPage(
      //         contact: this.contact,
      //       ),
      //     ),
      //   );
      // },
      leading: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: ProfilePicture(
            role: 'Commercial',
            radius: 20,
            fontsize: 10,
            tooltip: true,
          
            name: '${contact.name} ${contact.surname}',
            // shape: AvatarShape.circle(20)
            ),
      ),
      contentPadding: EdgeInsets.only(top: 6, left: 16, bottom: 6),
      title: Text(
        "${contact.name} ${contact.surname}",
        style: TextStyle(color: Colors.black),
      ),
      subtitle: 
      Row(
        children:[
          Text(
        "Mobile",
        style: TextStyle(color: Colors.black),
      ),
      SizedBox(width:5),
      Text(
        contact.phone,
        style: TextStyle(color: Colors.black),
      ),
        ],
      ),
      trailing: Padding(
        padding: const EdgeInsets.only(right: 24),
        child: 
        IconButton(
        icon:Icon(
          Icons.phone_outlined,
          size: 24,
        ),
        onPressed: () async {
  final Uri phoneUri = Uri(scheme: 'tel', path: contact.phone);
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
)
      ),
    );
  }
}