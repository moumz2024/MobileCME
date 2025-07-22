
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


class EntrepriseSingleInfoRow extends StatelessWidget {
  const EntrepriseSingleInfoRow({super.key, 
    required this.singleInfo,
    required this.singleIcon
  });

  final String singleInfo;
  final IconData singleIcon;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.only(top: 6, left: 24, bottom: 6),
      leading: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Icon(
          singleIcon,
          size: 28,
        ),
      ),
      title: Text(singleInfo),
    );
  }
}