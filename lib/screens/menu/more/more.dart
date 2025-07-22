import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:prospectra/screens/authentication/handlers/api_handler.dart';
import 'package:prospectra/screens/authentication/login.dart';
import 'package:prospectra/screens/menu/historique.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:figma_squircle/figma_squircle.dart';
import 'drawer_header.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: 125,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF3FAE2A), Color.fromARGB(255, 131, 212, 115)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  // borderRadius: BorderRadius.only(
                  //   bottomLeft: Radius.circular(80),
                  // ),
                ),
              ),
              MyHeaderDrawer(),
            ],
          ),
          SizedBox(height:10),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildListTile(FluentIcons.note_24_regular, 'Mes notes', trailing: true),
                _buildListTile(FluentIcons.document_24_regular, 'Mes documents', trailing: true),
                _buildListTile(FluentIcons.history_24_regular, "Historique d'activités", trailing: true, onPressed: () async {
                  showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
    // Navigator.of(context).pop(); // Close the dialog
  await Future.delayed(const Duration(milliseconds: 100));
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => ActivityHistoryScreen(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) => ActivityHistoryScreen(),
    //   ),
    // );
  },),
                // _buildListTile(Icons.info_outline, 'Info utiles'),
                _buildListTile(FluentIcons.warning_24_regular, 'Rapports et FeedBack', trailing: true),
               // _buildListTile(Icons.language, 'Langues'),
                _buildListTile(FluentIcons.settings_24_regular, 'Paramètres', trailing: true),
                _buildListTile(FluentIcons.sign_out_24_regular, 'Se déconnecter', color: Color(0xFF3FAE2A), trailing: true, onPressed: () async {
                 final confirm = await showDialog<bool>(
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
      title: const Text('Déconnexion'),
      content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
      actions: [
        TextButton(
           onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Annuler'),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text('Se déconnecter', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  ),
);
                 
                 
                 if (confirm == true) {
      await ApiHandler().logout();

      // Optional feedback
      
 showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
  child: SizedBox(
    height: 50,
    width: 50,
    child: CircularProgressIndicator(
      strokeWidth: 4,
      valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
    ),
  ),
),

    );

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
//    Navigator.of(context).pushAndRemoveUntil(PageRouteBuilder(
//   pageBuilder: (_, __, ___) => Login(),
//   transitionsBuilder: (_, animation, __, child) {
//     return FadeTransition(opacity: animation, child: child);
//   },
  
//    ),
// (route) => false,
// );
Future.delayed(Duration.zero, () {
  context.go('/login');

  // Navigator.of(context).(
  //   PageRouteBuilder(
  //     pageBuilder: (_, __, ___) => Login(),
  //     transitionsBuilder: (_, animation, __, child) {
  //       return FadeTransition(opacity: animation, child: child);
  //     },
  //   ),
  //   (route) => false,
  // );
  ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Déconnexion réussie')),
      );
  });

     
    }
                
                }),
              ],
            ),
          )
        ],
      ),
      
    );
  }
  Widget _buildListTile(
  IconData icon,
  String title, {
  bool trailing = false,
  Color color = Colors.black,
  VoidCallback? onPressed,
}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
    child: Column(
      children: [
        InkWell(
          onTap: onPressed,
          child: ListTile(
            leading: Icon(icon, color: const Color(0xFF3FAE2A)),
            title: Text(
              title,
              style: const TextStyle(
                color: Color.fromARGB(255, 110, 110, 110),
                fontSize: 13,
              ),
            ),
            trailing: trailing
                ? const Icon(Icons.keyboard_arrow_right, color: Colors.grey, size: 24)
                : null,
          ),
        ),
        Divider(height: 1, color: Colors.grey.shade300),
      ],
    ),
  );
}

}
