// // import 'package:mrz_parser/mrz_parser.dart';

// // class MrzDataWrapper {
// //   final MRZResult mrz;
// //   final List<String> lines;

// //   MrzDataWrapper({required this.mrz, required this.lines});
// // }

// // class MrzUtils {
// //   static MrzDataWrapper? extractAndParseMrz(String rawText) {
// //     final lines = rawText
// //         .split('\n')
// //         .map((line) => line.replaceAll(' ', '').trim())
// //         .where((line) => line.length >= 25 && line.length <= 35)
// //         .toList();

// //     for (int i = 0; i <= lines.length - 3; i++) {
// //       final three = lines.sublist(i, i + 3);
// //       final parsed = MRZParser.tryParse(three);
// //       if (parsed != null) {
// //         return MrzDataWrapper(mrz: parsed, lines: three);
// //       }
// //     }
// //     return null;
// //   }
// // }






// // import 'package:mrz_parser/mrz_parser.dart';

// // class MrzDataWrapper {
// //   final MRZResult mrz;
// //   final List<String> lines;

// //   MrzDataWrapper({required this.mrz, required this.lines});
// // }

// // class MrzUtils {
// //   static MrzDataWrapper? extractAndParseMrz(String rawText) {
// //     final lines = rawText
// //         .split('\n')
// //         .map((line) => line.replaceAll(' ', '').trim())
// //         .where((line) => line.length == 30) // 👈 Exactement 30 caractères
// //         .toList();

// //     for (int i = 0; i <= lines.length - 3; i++) {
// //       final three = lines.sublist(i, i + 3);
// //       final parsed = MRZParser.tryParse(three);
// //       if (parsed != null) {
// //         return MrzDataWrapper(mrz: parsed, lines: three);
// //       }
// //     }

// //     return null;
// //   }
// // }




// import 'package:mrz_parser/mrz_parser.dart';

// class MrzDataWrapper {
//   final MRZResult mrz;
//   final List<String> lines;

//   MrzDataWrapper({required this.mrz, required this.lines});
// }

// class MrzUtils {
//   // static MrzDataWrapper? extractAndParseMrz(String rawText) {
//   //   // Découper les lignes, nettoyer
//   //   final cleanedLines = rawText
//   //       .split('\n')
//   //       .map((line) => line.replaceAll(' ', '').trim())
//   //       .where((line) => line.length >= 25 && line.length <= 34) // ligne 3 parfois moins régulière
//   //       .toList();

//   //   // Glissement sur toutes les triplets de lignes possibles
//   //   for (int i = 0; i <= cleanedLines.length - 3; i++) {
//   //     final l1 = cleanedLines[i];
//   //     final l2 = cleanedLines[i + 1];
//   //     final l3 = cleanedLines[i + 2];

//   //     // 🔍 Filtrage spécifique au format algérien
//   //     final isLikelyDZMrz = 
//   //         RegExp(r'^ID[DZA]{3}\w{9}<+$').hasMatch(l1) &&
//   //         RegExp(r'^\d{7}[MF]\d{6}DZA<+[\d]?$').hasMatch(l2) &&
//   //         l3.contains('<<'); // Ligne nom/prénom

//   //     if (isLikelyDZMrz) {
//   //       final parsed = MRZParser.tryParse([l1, l2, l3]);
//   //       if (parsed != null) {
//   //         return MrzDataWrapper(mrz: parsed, lines: [l1, l2, l3]);
//   //       }
//   //     }
//   //   }

//   //   return null;
//   // }

//   // class MrzUtils {
//   static MrzDataWrapper? extractAndParseMrz(String rawText) {
//     // Découpe + nettoyage très agressif
//     final lines = rawText
//         .split('\n')
//         .map((line) => line.replaceAll(RegExp(r'[^A-Z0-9<]'), '').trim())
//         .where((line) => line.length >= 25 && line.length <= 35)
//         .toList();

//     print("🔍 Lignes candidates pour MRZ:");
//     for (var l in lines) print("> $l");

//     // Cherche 3 lignes consécutives parsables
//     for (int i = 0; i <= lines.length - 3; i++) {
//       final candidate = lines.sublist(i, i + 3);
//       final parsed = MRZParser.tryParse(candidate);
//       if (parsed != null) {
//         print("✅ MRZ détecté !");
//         return MrzDataWrapper(mrz: parsed, lines: candidate);
//       }
//     }

//     print("❌ Aucun MRZ parsable.");
//     return null;
//   }
// // }

// }

// // import 'package:mrz_parser/mrz_parser.dart';

// // class MrzDataWrapper {
// //   final MRZResult mrz;
// //   final List<String> lines;

// //   MrzDataWrapper({required this.mrz, required this.lines});
// // }

// // class MrzUtils {
// //   static MrzDataWrapper? extractAndParseMrz(String rawText) {
// //     final lines = rawText
// //         .split('\n')
// //         .map((line) => line.replaceAll(' ', '').trim())
// //         .where((line) => line.length >= 25 && line.length <= 36)
// //         .toList();

// //     for (int i = 0; i <= lines.length - 3; i++) {
// //       final three = lines.sublist(i, i + 3);
// //       final parsed = MRZParser.tryParse(three);
// //       if (parsed != null) {
// //         return MrzDataWrapper(mrz: parsed, lines: three);
// //       }
// //     }
// //     return null;
// //   }
// // }

// import 'package:mrz_parser/mrz_parser.dart';

// class MrzDataWrapper {
//   final MRZResult mrz;
//   final List<String> lines;

//   MrzDataWrapper({required this.mrz, required this.lines});

//   String? get documentNumber => mrz.documentNumber;
//   String? get nationality => mrz.nationalityCountryCode;
//   DateTime? get birthDate => mrz.birthDate;       // Format: YYMMDD
//   Sex? get gender => mrz.sex;
//   DateTime? get expiryDate => mrz.expiryDate;
//   String? get lastName => mrz.surnames.replaceAll('<', ' ');
//   String? get firstName => mrz.givenNames.replaceAll('<', ' ');
// }


import 'package:mrz_parser/mrz_parser.dart';

class MrzDataWrapper {
  final MRZResult mrz;
  final List<String> lines;

  MrzDataWrapper({required this.mrz, required this.lines});

  String? get documentNumber => mrz.documentNumber;
  String? get nationality => mrz.nationalityCountryCode;
  DateTime get birthDate => mrz.birthDate;
  Sex get gender => mrz.sex;
  DateTime get expiryDate => mrz.expiryDate;
  String? get lastName => mrz.surnames?.replaceAll('<', ' ').trim();
  String? get firstName => mrz.givenNames?.replaceAll('<', ' ').trim();

  static String _formatDate(String? yymmdd) {
    if (yymmdd == null || yymmdd.length != 6) return '';
    final year = int.parse(yymmdd.substring(0, 2));
    final month = yymmdd.substring(2, 4);
    final day = yymmdd.substring(4, 6);
    final fullYear = (year >= 50 ? 1900 + year : 2000 + year);
    return "$day/$month/$fullYear";
  }
}

class MrzUtils {
  /// Extrait les lignes de texte du MRZ à partir du texte brut OCR,
  /// filtre les lignes pertinentes, et tente un parsing avec mrz_parser.
  static MrzDataWrapper? extractAndParseMrz(String rawText) {
    final lines = rawText
        .split('\n')
        .map((line) => line.replaceAll(' ', '').replaceAll('«', '<').trim())
        .where((line) => line.contains(RegExp(r'<{2,}')))
        .toList();

    for (int i = 0; i <= lines.length - 3; i++) {
      final candidate = lines.sublist(i, i + 3);

      // Vérifie que chaque ligne fait entre 25 et 35 caractères (format MRZ)
      final valid = candidate.every((line) => line.length >= 25 && line.length <= 35);
      if (!valid) continue;

      final parsed = MRZParser.tryParse(candidate);
      if (parsed != null) {
        return MrzDataWrapper(mrz: parsed, lines: candidate);
      }
    }

    return null;
  }
}
