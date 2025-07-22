import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:prospectra/screens/menu/contacts/pages/details.dart';
import '../models/contact.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../portfeuille/models/entreprise.dart';

class ContactDetailsPageWithDismissLoader extends StatefulWidget {
  final Contact contact;
  const ContactDetailsPageWithDismissLoader({Key? key, required this.contact}) : super(key: key);

  @override
  State<ContactDetailsPageWithDismissLoader> createState() => _ContactDetailsPageWithDismissLoaderState();
}

class _ContactDetailsPageWithDismissLoaderState extends State<ContactDetailsPageWithDismissLoader> {
  @override
  void initState() {
    super.initState();

    // Dismiss the loading dialog *after* the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.of(context, rootNavigator: true).pop(); // Close the loading dialog
    });
  }

  @override
  Widget build(BuildContext context) {
    return ContactDetailsPage(contact: widget.contact);
  }
}
