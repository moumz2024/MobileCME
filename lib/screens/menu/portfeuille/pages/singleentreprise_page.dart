
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter/material.dart';
import '../models/entreprise.dart';
import '../ui/entreprise_singleinfo_row.dart';
import 'package:url_launcher/url_launcher.dart';


class SingleEntreprisePage extends StatelessWidget {
  final Entreprise entreprise;

  const SingleEntreprisePage({super.key, required this.entreprise});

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
            radius: 28,
            fontsize: 22,
            tooltip: true,
          
            name: '${entreprise.name}',
            // shape: AvatarShape.circle(20)
            ),
          ),
          SizedBox(
            height: 16,
          ),
          Column(children: [
            Text(
              "${entreprise.name}",
              style: TextStyle(fontSize: 13),//Theme.of(context).textTheme.displayLarge,
            ),
          ]),
          SizedBox(
            height: 28,
          ),
          EntrepriseSingleInfoRow(
            singleInfo: entreprise.phone,
            singleIcon: Icons.phone_outlined,
          ),
          EntrepriseSingleInfoRow(
            singleInfo: entreprise.email,
            singleIcon: Icons.email_outlined,
          ),
          EntrepriseSingleInfoRow(
            singleInfo: "${entreprise.address},\n${entreprise.city}",
            singleIcon: Icons.location_on_outlined,
          ),
          EntrepriseSingleInfoRow(
            singleInfo: "@${entreprise.contact}",
            singleIcon: Icons.account_circle_outlined,
          )
        ]),
      // ),
    );
  }
}