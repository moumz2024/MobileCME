// import 'package:faker/faker.dart' as fake;
// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import '../../contacts/models/contact.dart';
// import '../ui/entreprise_row.dart';
// import '../models/entreprise.dart';
// import 'dart:math';
// import '../util/utils.dart' as Utils;

// class EntrepriseListPage extends StatefulWidget {
//   @override
//   _EntrepriseListPageState createState() => _EntrepriseListPageState();
// }

// class _EntrepriseListPageState extends State<EntrepriseListPage> with SingleTickerProviderStateMixin ,  AutomaticKeepAliveClientMixin  {
//   @override
//   bool get wantKeepAlive => true;
//   final int _entrepriseListNumberPeople = 25;
//   final _faker = fake.Faker();
//   final List<Entreprise> _allEntreprises = [];

//   List<Entreprise> _filteredEntreprises = [];
//   String _searchQuery = '';
//   // bool _isAscending = true;

// String fakeAlgerianPhoneNumber() {
//   final random = Random();
//   final List<String> prefixes = ['05', '06', '07'];
//   final String prefix = prefixes[random.nextInt(prefixes.length)];
//   final String number = List.generate(8, (_) => random.nextInt(10)).join();
//   return '$prefix$number';
// }

// List<Entreprise> _entrepriseList = [];
// late TabController _tabController;

// @override
// void initState() {
//    _tabController = TabController(length: 2, vsync: this);
//   super.initState();

//   // Generate the list once
//   for (int i = 0; i < _entrepriseListNumberPeople; i++) {
//    String companyName = _faker.company.name();
//     String contactFirstName = _faker.person.firstName();
//     String contactLastName = _faker.person.lastName();
//     String domainName = _faker.internet.domainName();
//     Contact companyContact = Contact(
//       name: contactFirstName,
//                     surname: contactLastName,
//                     phone: fakeAlgerianPhoneNumber(),
//                     email: Utils.createEmail(
//                         contactFirstName, contactLastName, domainName),
//                     address: _faker.address.streetAddress(),
//                     city: _faker.address.city(),
//                     username: Utils.createUsername(
//                         contactFirstName, contactLastName),
//                     company: _faker.company.name(),
//     );//"$contactFirstName $contactLastName";
//    String type = (Random().nextBool()) ? 'client' : 'prospect';

//     Entreprise entreprise = Entreprise(
//       name: companyName,
//       contact: companyContact,
//       phone: fakeAlgerianPhoneNumber(),
//       email: Utils.createEmail(contactFirstName, contactLastName, domainName),
//       address: _faker.address.streetAddress(),
//       city: _faker.address.city(),
//       state: type,
//     );

//     _allEntreprises.add(entreprise);
//   }
//   // ✅ Initialize the filtered list so it shows data
//   _filteredEntreprises = List.from(_allEntreprises);
// }

// bool _isAscending = true;

// void _sortEntreprises() {
//   setState(() {
//     _filteredEntreprises.sort((a, b) =>
//         _isAscending ? a.name.compareTo(b.name) : b.name.compareTo(a.name));
//   });
// }

// void _generateContacts() {
//   for (int i = 0; i < _entrepriseListNumberPeople; i++) {
//     String companyName = _faker.company.name();
//     String contactFirstName = _faker.person.firstName();
//     String contactLastName = _faker.person.lastName();
//     String domainName = _faker.internet.domainName();
//     Contact companyContact = Contact(
//       name: contactFirstName,
//                     surname: contactLastName,
//                     phone: fakeAlgerianPhoneNumber(),
//                     email: Utils.createEmail(
//                         contactFirstName, contactLastName, domainName),
//                     address: _faker.address.streetAddress(),
//                     city: _faker.address.city(),
//                     username: Utils.createUsername(
//                         contactFirstName, contactLastName),
//                     company: _faker.company.name(),
//     );
// String type = (Random().nextBool()) ? 'client' : 'prospect';
//     Entreprise entreprise = Entreprise(
//       name: companyName,
//       contact: companyContact,
//       phone: fakeAlgerianPhoneNumber(),
//       email: Utils.createEmail(contactFirstName, contactLastName, domainName),
//       address: _faker.address.streetAddress(),
//       city: _faker.address.city(),
//       state: type,

//     );

//     _allEntreprises.add(entreprise);
//   }
// }


//   void _sortContacts() {
//     setState(() {
//       _filteredEntreprises.sort((a, b) =>
//           _isAscending ? a.name.compareTo(b.name) : b.name.compareTo(a.name));
//     });
//   }

//   void _filterContacts(String query) {
//     setState(() {
//       _searchQuery = query;
//       _filteredEntreprises = _allEntreprises
//           .where((contact) =>
//               contact.name.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//       _sortContacts();
//     });
//   }

//   void _toggleSortOrder() {
//     setState(() {
//       _isAscending = !_isAscending;
//       _sortContacts();
//     });
//   }
// bool _isSearching = false;

//   @override
//   Widget build(BuildContext context) {
//     final screenSize = MediaQuery.of(context).size;
//     return Scaffold(

// appBar: PreferredSize(
//     preferredSize: Size.fromHeight(kToolbarHeight),
//     child: Material(
//       elevation: 6,
//       shadowColor: Colors.black.withOpacity(0.3),
//       child:
        


// AppBar(
//   elevation: 0, // default is 4; increase for stronger shadow
//         backgroundColor: Colors.white,
//   title:Container(
//           // padding: EdgeInsets.symmetric(horizontal:15),
//           width: screenSize.width*0.9,
//         child:
  
//   TextField(
    
//       onChanged: _filterContacts,
//       style: TextStyle(color: Colors.black),
//       decoration: InputDecoration(
//         hintText: 'Search contacts...',
//         hintStyle: TextStyle(color: Colors.grey[600]),
//         border: InputBorder.none,
//         prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
//         suffixIcon: IconButton(
//           icon: Icon(Icons.clear, color: Colors.grey[600]),
//           onPressed: () {
//             setState(() {
//               _searchQuery = '';
//               _filteredEntreprises = List.from(_allEntreprises);
//             });
//           },
//         ),
//       ),
//   ),
//   ),
//   actions: [
//     IconButton(
//   icon: Icon(
//     _isAscending ? Icons.sort_by_alpha_outlined : Icons.sort_outlined,
//   ),
//   onPressed: () {
//     _isAscending = !_isAscending;
//     _sortEntreprises();
//   },
// ),

//   ],
// ),
//     ),
//     ),
// backgroundColor: Color(0xFFF8F9FB),
// body: DefaultTabController(
//       length: 2,
//       child:  Scaffold(
//       backgroundColor: Color(0xFFF8F9FB),//Colors.white,
//       appBar: PreferredSize(
//     preferredSize: Size.fromHeight(60), // height of bottom only
//     child: AppBar(
//       automaticallyImplyLeading: false, // removes back button
//       toolbarHeight: 0, // removes the main AppBar height
//       elevation: 0, // no shadow unless you add it manually
//       backgroundColor: Colors.transparent, // or any color
//       bottom:TabBar(
//             tabs: [
//               Tab(text: 'Clients'),
//               Tab(text: 'Prospects'),
//             ],
//           ),
//         ),
//       ),
// body: TabBarView(
//    controller: _tabController,
//           children: [
//       SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         child: Column(
//           children: [

//            ListView.builder(
//   shrinkWrap: true,
//   physics: const NeverScrollableScrollPhysics(),
//   itemCount: _filteredEntreprises.length,
//   itemBuilder: (BuildContext context, int index) {
//     Entreprise thisEntreprise = _filteredEntreprises[index];

//     return InkWell(
//       onTap: () {
//         // Navigate to details page, etc.
//       },
//       child: EntrepriseRow(entreprise: thisEntreprise),
//     );
  

//                 })
//           ],
//         ),
    
//       ),
//        SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         child: Column(
//           children: [
//             ListView.builder(
//   shrinkWrap: true,
//   physics: const NeverScrollableScrollPhysics(),
//   itemCount: _filteredEntreprises.length,
//   itemBuilder: (BuildContext context, int index) {
//     Entreprise thisEntreprise = _filteredEntreprises[index];

//     return InkWell(
//       onTap: () {
//         // Navigate to details page, etc.
//       },
//       child: EntrepriseRow(entreprise: thisEntreprise),
//     );
  

                
//                 })
//           ],
//         ),
//       ),
//           ],
//       ),
//       ),
// ),
//     );
//   }
// }


import 'package:faker/faker.dart' as fake;
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/portfeuille/ui/info.dart';
import 'dart:math';
import '../../contacts/models/contact.dart';
import '../models/entreprise.dart';
import '../ui/entreprise_row.dart';
import '../util/utils.dart' as Utils;

class EntrepriseListPage extends StatefulWidget {
  @override
  _EntrepriseListPageState createState() => _EntrepriseListPageState();
}

class _EntrepriseListPageState extends State<EntrepriseListPage>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final int _entrepriseListNumberPeople = 25;
  final _faker = fake.Faker();
  final List<Entreprise> _allEntreprises = [];

  List<Entreprise> _filteredEntreprises = [];
  String _searchQuery = '';
  bool _isAscending = true;

  int _currentPage = 0;
  final int _itemsPerPage = 5;

  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();

    for (int i = 0; i < _entrepriseListNumberPeople; i++) {
      String companyName = _faker.company.name();
      String contactFirstName = _faker.person.firstName();
      String contactLastName = _faker.person.lastName();
      String domainName = _faker.internet.domainName();

      Contact companyContact = Contact(
        name: contactFirstName,
        surname: contactLastName,
        phone: fakeAlgerianPhoneNumber(),
        email: Utils.createEmail(contactFirstName, contactLastName, domainName),
        address: _faker.address.streetAddress(),
        city: _faker.address.city(),
        username: Utils.createUsername(contactFirstName, contactLastName),
        company: _faker.company.name(),
      );

      String type = (Random().nextBool()) ? 'client' : 'prospect';
      final List<String> possibleStatuses = [
  'intéressé',
  'non intéressé',
  'à relancer',
];

String status = possibleStatuses[Random().nextInt(possibleStatuses.length)];

final List<String> possibleMotifs = [
  'trop cher',
  'pas pour le moment',
  'problème service',
  'réseau instable',
];

String motif = possibleMotifs[Random().nextInt(possibleMotifs.length)];

      Entreprise entreprise = Entreprise(
        name: companyName,
        contact: companyContact,
        phone: fakeAlgerianPhoneNumber(),
        email: Utils.createEmail(contactFirstName, contactLastName, domainName),
        address: _faker.address.streetAddress(),
        city: _faker.address.city(),
        state: type,
        status: status,
        motif: motif
      );

      _allEntreprises.add(entreprise);
    }

    _filteredEntreprises = List.from(_allEntreprises);
  }

  String fakeAlgerianPhoneNumber() {
    final random = Random();
    final prefixes = ['05', '06', '07'];
    final prefix = prefixes[random.nextInt(prefixes.length)];
    final number = List.generate(8, (_) => random.nextInt(10)).join();
    return '$prefix$number';
  }

  List<Entreprise> get _pagedEntreprises {
    final filtered = _filteredEntreprises
        .where((e) =>
            _tabController.index == 0 ? e.state == 'client' : e.state == 'prospect')
        .toList();

    final start = _currentPage * _itemsPerPage;
    final end = (start + _itemsPerPage).clamp(0, filtered.length);
    return filtered.sublist(start, end);
  }

  void _sortEntreprises() {
    setState(() {
      _filteredEntreprises.sort((a, b) =>
          _isAscending ? a.name.compareTo(b.name) : b.name.compareTo(a.name));
    });
  }

  void _filterContacts(String query) {
    setState(() {
      _searchQuery = query;
      _currentPage = 0;
      _filteredEntreprises = _allEntreprises
          .where((e) => e.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
      _sortEntreprises();
    });
  }

  void _toggleSortOrder() {
    setState(() {
      _isAscending = !_isAscending;
      _sortEntreprises();
    });
  }

  void _nextPage() {
    final totalItems = _filteredEntreprises
        .where((e) =>
            _tabController.index == 0 ? e.state == 'client' : e.state == 'prospect')
        .length;
    final totalPages = (totalItems / _itemsPerPage).ceil();
    if (_currentPage < totalPages - 1) {
      setState(() {
        _currentPage++;
      });
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      setState(() {
        _currentPage--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final screenSize = MediaQuery.of(context).size;

    return SafeArea(
       top: false, // 👈 disables top padding
      child: 
    Scaffold(
      backgroundColor: Color(0xFFF8F9FB),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Material(
          elevation: 6,
          shadowColor: Colors.black.withOpacity(0.3),
          child: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            title: Container(
              width: screenSize.width * 0.9,
              child: TextField(
                onChanged: _filterContacts,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  hintText: 'Search contacts...',
                  hintStyle: TextStyle(color: Colors.grey[600]),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.clear, color: Colors.grey[600]),
                    onPressed: () {
                      setState(() {
                        _searchQuery = '';
                        _filteredEntreprises = List.from(_allEntreprises);
                        _currentPage = 0;
                      });
                    },
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(_isAscending
                    ? Icons.sort_by_alpha_outlined
                    : Icons.sort_outlined),
                onPressed: _toggleSortOrder,
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            onTap: (_) {
              setState(() {
                _currentPage = 0;
              });
            },
            tabs: [
              Tab(text: 'Clients'),
              Tab(text: 'Prospects'),
            ],
            indicatorColor: Colors.green,
            labelColor: Colors.black,
          ),
          // Expanded(
          //   child: TabBarView(
          //     controller: _tabController,
          //     children: [
          //       _buildEntrepriseList(),
          //       _buildEntrepriseList(),
          //     ],
          //   ),
          // ),
          Expanded(
  child: TabBarView(
    controller: _tabController,
    children: [
      _buildEntrepriseList('client'),
      _buildEntrepriseList('prospect'),
    ],
  ),
),

        ],
      ),
     
      bottomNavigationBar: 
      Container(
  decoration: BoxDecoration(
    color: Colors.white,
    border: Border(
      top: BorderSide(
        color: const Color.fromARGB(255, 237, 237, 237), // or Colors.white if you want contrast
        width: 1.0,
      ),
    ),
  ),
  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      SizedBox(
        width: 120,
        child: 
      ElevatedButton(
        onPressed: _previousPage,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 205, 245, 206),
          foregroundColor: Colors.green.shade800,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text('Previous'),
      ),
      ),
      SizedBox(width: 20),
      Text(
        'Page ${_currentPage + 1}',
        style: TextStyle(color: Colors.green.shade800, fontWeight: FontWeight.bold),
      ),
      SizedBox(width: 20),
      SizedBox(
        width: 120,
        child: 
      ElevatedButton(
        onPressed: _nextPage,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color.fromARGB(255, 205, 245, 206),
          foregroundColor: Colors.green.shade800,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Text('Next'),
      ),
      ),
    ],
  ),
),
    ),
    );
  }

//   Widget _buildEntrepriseList() {
//     return 
//     ListView.builder(
//       padding: EdgeInsets.symmetric(vertical: 2),
//       itemCount: _pagedEntreprises.length,
//       itemBuilder: (context, index) {
//         final entreprise = _pagedEntreprises[index];
//         return InkWell(
//           onTap: () {
//             // Handle tap
//           },
//           child: ContactCard(entreprise: entreprise,)
          
//         );
//       },
//     );
//   }
// }


Widget _buildEntrepriseList(String type) {
  final filtered = _filteredEntreprises
      .where((e) => e.state == type)
      .toList();

  final start = _currentPage * _itemsPerPage;
  final end = (start + _itemsPerPage).clamp(0, filtered.length);
  final paged = filtered.sublist(start, end);

  return ListView.builder(
    padding: EdgeInsets.symmetric(vertical: 2),
    itemCount: paged.length,
    itemBuilder: (context, index) {
      final entreprise = paged[index];
      return InkWell(
        onTap: () {
          // Handle tap
        },
        child: ContactCard(entreprise: entreprise),
      );
    },
  );
}
    }

// Card(
          //   color: Colors.white,
          //   margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          //   elevation: 3,
          //   shape: RoundedRectangleBorder(
          //     borderRadius: BorderRadius.circular(12),
          //   ),
          //   child: Container(
          //     height: 100, // 🔒 fixed height
          //     padding: const EdgeInsets.all(12.0),
          //     child: EntrepriseRow(entreprise: entreprise),
          //   ),
          // ),
 // bottomNavigationBar: Container(
      //   color: Colors.white,
      //   padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      //   child: Row(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       ElevatedButton(
      //         onPressed: _previousPage,
      //         child: Text('Previous'),
      //       ),
      //       SizedBox(width: 20),
      //       Text('Page ${_currentPage + 1}'),
      //       SizedBox(width: 20),
      //       ElevatedButton(
      //         onPressed: _nextPage,
      //         child: Text('Next'),
      //       ),
      //     ],
      //   ),
      // ),


//  @override
// void initState() {
//   super.initState();
//   _generateContacts();
//   _filteredEntreprises = List.from(_allEntreprises);
//   _sortContacts();
// }

// ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   child: const Icon(Icons.person_add_alt_1),
 // IconButton(
    //   icon: Icon(_isSearching ? Icons.close : Icons.search),
    //   onPressed: () {
    //     setState(() {
    //       if (_isSearching) {
    //         _searchQuery = '';
    //         _filteredEntreprises = List.from(_allEntreprises); // Reset list
    //       }
    //       _isSearching = !_isSearching;
    //     });
    //   },
    // ),
    // IconButton(
    //   icon: Icon(
    //     _isAscending ? Icons.sort_by_alpha  : Icons.sort_outlined
    //   ),
    //   onPressed: _toggleSortOrder,
    // ),

    //  _isSearching
  //     ? TextField(
  //       onChanged: _filterContacts,
  //       decoration: InputDecoration(
  //         hintText: 'Search contacts...',
  //         prefixIcon: Icon(Icons.search),
  //         border: OutlineInputBorder(
  //           borderRadius: BorderRadius.circular(12),
  //         ),
  //       ),
  //     )
  //     : Text(''),

  
    //   appBar: AppBar(
    //     title: Padding(
    //   padding: const EdgeInsets.all(3.0),
    //   child: TextField(
    //     onChanged: _filterContacts,
    //     decoration: InputDecoration(
    //       hintText: 'Search contacts...',
    //       prefixIcon: Icon(Icons.search),
    //       border: OutlineInputBorder(
    //         borderRadius: BorderRadius.circular(12),
    //       ),
    //     ),
    //   ),
    // ),
    //     actions: [
    //       IconButton(
    //         icon: Icon(
    //           _isAscending ? Icons.arrow_downward : Icons.arrow_upward,
    //         ),
    //         onPressed: _toggleSortOrder,
    //       ),
    //     ],
    //   ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               onChanged: _filterContacts,
//               decoration: InputDecoration(
//                 hintText: 'Search contacts...',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//             ),
//           ),
// //           Expanded(
// //             child:
// //             SingleChildScrollView(
// //         scrollDirection: Axis.vertical,
// //         child: Column(
// //           children: [
// //             ListView.builder(
// //                 shrinkWrap: true,
// //                 physics: const NeverScrollableScrollPhysics(),
// //                 itemCount: _contactListNumberPeople,
// //                 itemBuilder: (BuildContext context, int index) {
// //                   String companyName = _faker.company.name();
// //                   String contactFirstName = _faker.person.firstName();
// //                   String contactLastName = _faker.person.lastName();
// //                   String companyContact = "${contactFirstName} ${contactLastName}" ;
// //                   String domainName = _faker.internet.domainName();

// //                   Entreprise thisEntreprise = Entreprise(
// //                     name: companyName,
// //                     contact: companyContact,
// //                     phone: fakeAlgerianPhoneNumber(),
// //                     email: Utils.createEmail(
// //                          contactFirstName, contactLastName, domainName),
// //                     address: _faker.address.streetAddress(),
// //                     city: _faker.address.city(),
// //                     // username: Utils.createUsername(
// //                     //     contactFirstName, contactLastName),
// //                     // company: _faker.company.name(),
// //                   );

// //                   // return ContactRow(contact: thisPerson);
// //                   return InkWell(
// //   onTap: () {
// //     // Navigator.push(
// //     //   context,
// //     //   MaterialPageRoute(
// //     //     builder: (context) => ContactDetailsPage(contact: thisPerson),
// //     //   ),
// //     // );
// //   },
// //   // child: ContactRow(contact: thisPerson),
// // );
// //                 })
//       //     ],
//       //   ),
//       // ),
//             //  ListView.builder(
//             //   itemCount: _filteredContacts.length,
//             //   itemBuilder: (context, index) {
//             //     final contact = _filteredContacts[index];
//             //     return ListTile(
//             //       leading: CircleAvatar(
//             //         child: Text(contact.name[0].toUpperCase()),
//             //       ),
//             //       title: Text(contact.name),
//             //       onTap: () {
//             //         // Handle contact tap
//             //       },
//             //     );
//             //   },
//             // ),
//           // ),


//           Expanded(
//   child: ListView.builder(
//     itemCount: _filteredEntreprises.length,
//     itemBuilder: (context, index) {
//       final entreprise = _filteredEntreprises[index];
//       return ListTile(
//         leading: CircleAvatar(
//           child: Text(entreprise.name[0].toUpperCase()),
//         ),
//         title: Text(entreprise.name),
//         subtitle: Text(entreprise.phone),
//         onTap: () {
//           // Handle tap, e.g. navigate to detail page
//         },
//       );
//     },
//   ),
// ),

//         ],
//       ),




// Padding(
//   padding: EdgeInsets.fromLTRB(10,25,10,25),
// child:Column(
//   children: [
    
//     Expanded(
//       child: ListView.builder(
//         itemCount: _filteredEntreprises.length,
//         itemBuilder: (context, index) {
//           final entreprise = _filteredEntreprises[index];
//           return ListTile(
//             leading: CircleAvatar(
//               backgroundColor: Colors.green.shade100,
//               child: Text(entreprise.name[0].toUpperCase(), style: TextStyle(color: Colors.green),),
//             ),
//             title: Text(entreprise.name, ),
//             // subtitle: Text(entreprise.phone),
//             onTap: () {
//               // Handle tap
//             },
//           );
//         },
//       ),
//     ),
//   ],
// ),
// ),