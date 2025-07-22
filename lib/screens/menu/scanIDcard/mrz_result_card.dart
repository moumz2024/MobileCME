import 'package:flutter/material.dart';
import './mrz_utils.dart';

class MrzResultCard extends StatelessWidget {
  final MrzDataWrapper data;
  const MrzResultCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final r = data.mrz;
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nom           : ${r.surnames}"),
            Text("Prénoms       : ${r.givenNames}"),
            Text("Document N°   : ${r.documentNumber}"),
            Text("Nationalité   : ${r.nationalityCountryCode}"),
            Text("Sexe          : ${r.sex.name}"),
            Text("Naissance     : ${_formatDate(r.birthDate)}"),
            Text("Expiration    : ${_formatDate(r.expiryDate)}"),
            const Divider(),
            Text("Lignes MRZ:"),
            ...data.lines.map((e) => Text(e)),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime d) => "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
}
