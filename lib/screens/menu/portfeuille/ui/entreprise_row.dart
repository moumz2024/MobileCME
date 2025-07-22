import 'package:flutter/material.dart';
import '../models/entreprise.dart';
import './entreprise_singleinfo_row.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:url_launcher/url_launcher.dart';
import '../pages/details.dart';


class EntrepriseRow extends StatelessWidget {
  final Entreprise entreprise;

  const EntrepriseRow({super.key, required this.entreprise});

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
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ProfilePicture(
            role: 'Commercial',
            radius: 28,
            fontsize: 18,
            tooltip: true,
          
            name: '${entreprise.name}',
            // shape: AvatarShape.circle(20)
            ),
      ),
      contentPadding: EdgeInsets.only(top: 6, left: 10, bottom: 6),
      title: Text(
        "${entreprise.name}",
        style: TextStyle(color: Colors.black, fontSize: 16),
      ),

      // subtitle: 
      // Row(
      //   children:[
      //     Text(
      //   "Email : ",
      //   style: TextStyle(color: Colors.black),
      // ),
      // SizedBox(width:5),
      // Text(
      //   entreprise.email,
      //   style: TextStyle(color: Colors.black),
      // ),
      //   ],
      // ),
      trailing: Padding(
        padding: const EdgeInsets.only(right: 14),
        child: 
        IconButton(
        icon:Icon(
          Icons.info_outline,
          size: 28,
        ),
        onPressed: () {

Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EntrepriseDetailsPage(entreprise: entreprise,),
      ),
    );

        },
//         async {
//   final Uri phoneUri = Uri(scheme: 'tel', path: entreprise.phone);
//   if (await launchUrl(phoneUri)) {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Got it')),
//               );
//   } else {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('erreur')),
//               );
//   }
// }
)
      ),
    );
  }
}