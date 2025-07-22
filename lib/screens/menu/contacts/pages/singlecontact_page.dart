
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../ui/contact_singleinfo_row.dart';
import 'package:url_launcher/url_launcher.dart';


class SingleContactPage extends StatelessWidget {
  final Contact contact;

  const SingleContactPage({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return 
    // Scaffold(
    //   appBar: AppBar(
    //     backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    //     elevation: 0,
    //     leading: IconButton(
    //       icon: Icon(Icons.arrow_back),
    //       onPressed: () {
    //         Navigator.pop(context);
    //       },
    //     ),
    //   ),
    //   body: 
      SingleChildScrollView(
        child: Column(children: [
          Center(
            child:ProfilePicture(
            role: 'Commercial',
            radius: 20,
            fontsize: 16,
            tooltip: true,
          
            name: '${contact.name} ${contact.surname}',
            // shape: AvatarShape.circle(20)
            ),
          ),
          SizedBox(
            height: 16,
          ),
          Column(children: [
            Text(
              "${contact.name} ${contact.surname}",
              style: Theme.of(context).textTheme.displayLarge,
            ),
          ]),
          SizedBox(
            height: 28,
          ),
          ContactSingleInfoRow(
            singleInfo: contact.phone,
            singleIcon: Icons.phone_outlined,
          ),
          ContactSingleInfoRow(
            singleInfo: contact.email,
            singleIcon: Icons.email_outlined,
          ),
          ContactSingleInfoRow(
            singleInfo: "${contact.address},\n${contact.city}",
            singleIcon: Icons.location_on_outlined,
          ),
          ContactSingleInfoRow(
            singleInfo: "@${contact.username}",
            singleIcon: Icons.account_circle_outlined,
          )
        ]),
      // ),
    );
  }
}