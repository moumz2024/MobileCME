// import '../../contacts/models/contact.dart';

// class Entreprise {
//   final String name;
//   final Contact contact;
//   final String phone;
//   final String email;
//   final String address;
//   final String city;
//   final String state;
//   // final String username;
//   // final String company;

//   Entreprise({
//     required this.name,
//     required this.contact,
//     required this.phone,
//     required this.email,
//     required this.address,
//     required this.city,
//     required this.state,
//     // required this.username,
//     //  required this.company,
//   });
// }


import '../../contacts/models/contact.dart';

// enum Status {
//   aucun,
//   interesse,
//   pasInteresse,
//   aRelancer,
// }

// class Entreprise {
//   final String name;
//   final Contact contact;
//   final String phone;
//   final String email;
//   final String address;
//   final String city;
//   final String state;
//   final String status;

//   Entreprise({
//     required this.name,
//     required this.contact,
//     required this.phone,
//     required this.email,
//     required this.address,
//     required this.city,
//     required this.state,
//     required this.status,
//   });
// }

class Entreprise {
  final String name;
  final Contact contact;
  final String phone;
  final String email;
  final String address;
  final String city;
  final String state;
  final String status;
  String motif;
  final List<String> offres; // Add this

  Entreprise({
    required this.name,
    required this.contact,
    required this.phone,
    required this.email,
    required this.address,
    required this.city,
    required this.state,
    required this.status,
    required this.motif,
    List<String>? offres,
  }) : offres = offres ?? [];
}
