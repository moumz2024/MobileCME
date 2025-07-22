// import 'package:faker/faker.dart' as fake;
// import 'package:flutter/material.dart' ;
// import 'package:flutter/rendering.dart';
// import 'package:prospectra/screens/menu/contacts/pages/ContactDetailsPageWithDismissLoader%20.dart';
// import '../models/contact.dart';
// import './details.dart';
// import 'dart:math' ;
// import '../ui/contact_row.dart';
// import '../util/utils.dart' as Utils;

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key});
//   // final String title;

//   @override
//   _MyHomePageState createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> with SingleTickerProviderStateMixin , AutomaticKeepAliveClientMixin  {
//   @override
//   bool get wantKeepAlive => true;
//   final int _contactListNumberPeople = 25;
//   final _faker = fake.Faker();

// late List<Contact> _clientContacts;
// late List<Contact> _prospectContacts;

// @override
// void initState() {
//   super.initState();

//   _clientContacts = List.generate(_contactListNumberPeople, (_) => _generateContact('client'));
//   _prospectContacts = List.generate(_contactListNumberPeople, (_) => _generateContact('prospect'));
  
// }

// Contact _generateContact(String type) {
//   String first = _faker.person.firstName();
//   String last = _faker.person.lastName();
//   String domain = _faker.internet.domainName();

//   return Contact(
//     name: first,
//     surname: last,
//     phone: fakeAlgerianPhoneNumber(),
//     email: Utils.createEmail(first, last, domain),
//     address: _faker.address.streetAddress(),
//     city: _faker.address.city(),
//     username: Utils.createUsername(first, last),
//     company: _faker.company.name() + ' ($type)',
//   );
// }


// String fakeAlgerianPhoneNumber() {
//   final random = Random();
//   final List<String> prefixes = ['05', '06', '07'];
//   final String prefix = prefixes[random.nextInt(prefixes.length)];
//   final String number = List.generate(8, (_) => random.nextInt(10)).join();
//   return '$prefix$number';
// }


//   @override
//   Widget build(BuildContext context) {
//     return 
// Scaffold(
//   body: DefaultTabController(
//     length: 2,
//     child: NestedScrollView(
//       headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
//         return [
//           SliverAppBar(
//             pinned: true,
//             floating: true,
//             backgroundColor: Colors.white,
//             elevation: 1,
//             toolbarHeight: 0, // hide top bar
//             bottom: TabBar(
//               tabs: [
//                 Tab(text: 'Clients'),
//                 Tab(text: 'Prospects'),
//               ],
//               indicatorColor: Colors.green,
//               labelColor: Colors.black,
//             ),
//           ),
//         ];
//       },
//       body: TabBarView(
//         children: [
//           _buildScrollableTabContent(_clientContacts),
//           _buildScrollableTabContent(_prospectContacts),
//         ],
//       ),
//     ),
//   ),
//     );
    
//   }
// }
// Future<void> _navigateToContactPage(BuildContext context, Contact contact) async {
//   // 1. Show the loading dialog
//   showDialog(
//     context: context,
//     barrierDismissible: false,
//     builder: (context) => const Center(
//       child: SizedBox(
//         height: 50,
//         width: 50,
//         child: CircularProgressIndicator(
//           strokeWidth: 4,
//           valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
//         ),
//       ),
//     ),
//   );

//   // 2. Slight delay (optional, to simulate processing)
//   await Future.delayed(const Duration(milliseconds: 300));

//   // 3. Navigate to the next screen (keep dialog up)
//   Navigator.of(context).push(
//     PageRouteBuilder(
//       opaque: true,
//       pageBuilder: (_, __, ___) => ContactDetailsPageWithDismissLoader(contact: contact),
//       transitionsBuilder: (_, animation, __, child) {
//         return FadeTransition(opacity: animation, child: child);
//       },
//     ),
//   );
// }

// Widget _buildScrollableTabContent(List<Contact> contacts) {
//   return ListView.builder(
    
//     key: PageStorageKey('contacts-${contacts.hashCode}'), // unique per tab
//     itemCount: contacts.length,
//     itemBuilder: (context, index) {
//       final contact = contacts[index];
//       return Theme(
//   data: Theme.of(context).copyWith(
//     splashColor: Colors.transparent,
//     highlightColor: Colors.transparent,
//   ),
//   child:InkWell(
//         onTap: () async{
//   // _navigateToContactPage(context, contact);
//    showDialog(
//       context: context,
//       barrierDismissible: true, // prevent closing while loading
//      builder: (context) => const Center(
//   child: SizedBox(
//     height: 50,
//     width: 50,
//     child: CircularProgressIndicator(
//       strokeWidth: 4,
//       valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
//     ),
//   ),
// ),

//     );

//    try {
//       // Simulate loading or fetch your actual data here
//       await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
//     } finally {
//       // Ensure the loading dialog closes
//       Navigator.of(context, rootNavigator: true).pop();
//     }

//     // Use pushReplacement if you don't want to return back, or push if you do
//     // Navigator.of(context).pop(); // Close the dialog
//     await Future.delayed(Duration.zero, () {
//           Navigator.of(context).push(PageRouteBuilder(
//   pageBuilder: (_, __, ___) => ContactDetailsPage(contact: contact),
//   transitionsBuilder: (_, animation, __, child) {
//     return FadeTransition(opacity: animation, child: child);
//   },
// ));});
// },   
//         child: Container(
//     color: Color(0xFFF8F9FB), // 👈 change to your desired color
//     child: ContactRow(contact: contact),
//   ),
//   ),
//       );
//     },
//   );
// }


import 'package:faker/faker.dart' as fake;
import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/contacts/pages/details.dart';
import '../models/contact.dart';
import './details.dart';
import '../ui/contact_row.dart';
import '../util/utils.dart' as Utils;
import 'dart:math';
import 'package:shimmer/shimmer.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final int _contactListNumberPeople = 25;
  late List<Contact> _clientContacts;
  late List<Contact> _prospectContacts;

  bool isClientLoaded = false;
  bool isProspectLoaded = false;

  @override
  void initState() {
    super.initState();
    _clientContacts =
        List.generate(_contactListNumberPeople, (_) => _generateContact('client'));
    _prospectContacts =
        List.generate(_contactListNumberPeople, (_) => _generateContact('prospect'));
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // required for AutomaticKeepAliveClientMixin
    return Scaffold(
      body: DefaultTabController(
        length: 2,
        child: NestedScrollView(
          headerSliverBuilder: (context, _) => [
            SliverAppBar(
              pinned: true,
              floating: true,
              backgroundColor: const Color(0xFFF8F9FB),
              elevation: 1,
              toolbarHeight: 0,
              bottom: PreferredSize(
  preferredSize: const Size.fromHeight(kToolbarHeight),
  child:Theme(
  data: Theme.of(context).copyWith(
    splashColor: Colors.transparent,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
  ),
  child: TabBar(
                tabs: [
                  Tab(text: 'Clients'),
                  Tab(text: 'Prospects'),
                ],
                overlayColor: WidgetStateProperty.all(Colors.transparent),
                indicatorColor: Colors.green,
                labelColor: Colors.black,
              ),
              ),
              ),
            ),
          ],
          body: TabBarView(
            children: [
              _ContactTab(
                tabKey: 'clients',
                getContacts: () => _clientContacts,
                isLoaded: isClientLoaded,
                onLoaded: () => setState(() => isClientLoaded = true),
              ),
              _ContactTab(
                tabKey: 'prospects',
                getContacts: () => _prospectContacts,
                isLoaded: isProspectLoaded,
                onLoaded: () => setState(() => isProspectLoaded = true),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Contact _generateContact(String type) {
    final faker = fake.Faker();
    String first = faker.person.firstName();
    String last = faker.person.lastName();
    String domain = faker.internet.domainName();

    return Contact(
      name: first,
      surname: last,
      phone: fakeAlgerianPhoneNumber(),
      email: Utils.createEmail(first, last, domain),
      address: faker.address.streetAddress(),
      city: faker.address.city(),
      username: Utils.createUsername(first, last),
      company: '${faker.company.name()} ($type)',
    );
  }

  String fakeAlgerianPhoneNumber() {
    final random = Random();
    const List<String> prefixes = ['05', '06', '07'];
    final prefix = prefixes[random.nextInt(prefixes.length)];
    final number = List.generate(8, (_) => random.nextInt(10)).join();
    return '$prefix$number';
  }
}


class _ContactTab extends StatefulWidget {
  final String tabKey;
  final List<Contact> Function() getContacts;
  final bool isLoaded;
  final VoidCallback onLoaded;

  const _ContactTab({
    super.key,
    required this.tabKey,
    required this.getContacts,
    required this.isLoaded,
    required this.onLoaded,
  });

  @override
  State<_ContactTab> createState() => _ContactTabState();
}

class _ContactTabState extends State<_ContactTab> {
  late List<Contact> _contacts;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    if (widget.isLoaded) {
      // ✅ Data already loaded → use cached data instantly, no shimmer
      _contacts = widget.getContacts();
      isLoading = false;
    } else {
      // 🚧 First-time load → show shimmer
      Future.delayed(const Duration(milliseconds: 500)).then((_) {
        if (!mounted) return;
        setState(() {
          _contacts = widget.getContacts();
          isLoading = false;
        });
        widget.onLoaded(); // Notify parent to cache this tab as loaded
      });
    }
  }
void refreshContacts() {
    setState(() {
      isLoading = true;
    });

    Future.delayed(const Duration(milliseconds: 500)).then((_) {
      if (!mounted) return;
      setState(() {
        _contacts = widget.getContacts();
        isLoading = false;
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return ListView.builder(
        key: PageStorageKey('shimmer-${widget.tabKey}'),
        itemCount: 10,
        itemBuilder: (_, __) => const _ContactShimmer(),
      );
    }

    return RefreshIndicator(
      onRefresh: () async => refreshContacts(),
      child: ListView.builder(
        key: PageStorageKey(widget.tabKey),
        itemCount: _contacts.length,
        itemBuilder: (_, index) => _ContactTile(contact: _contacts[index]),
      ),
    );
  }
}



class _ContactShimmer extends StatelessWidget {
  const _ContactShimmer();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        padding: const EdgeInsets.all(16),
        color: const Color(0xFFF8F9FB),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 12, width: 150, color: Colors.white),
                  const SizedBox(height: 8),
                  Container(height: 12, width: 100, color: Colors.white),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class _ContactTile extends StatelessWidget {
  final Contact contact;

  const _ContactTile({required this.contact});

  void _navigateToDetails(BuildContext context) async {
    // Optional quick loading indicator
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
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

    await Future.delayed(const Duration(milliseconds: 300));

    if (context.mounted) {
      Navigator.of(context, rootNavigator: true).pop();
      Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => ContactDetailsPage(contact: contact),
          transitionsBuilder: (_, animation, __, child) =>
              FadeTransition(opacity: animation, child: child),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
      ),
      child: InkWell(
        onTap: () => _navigateToDetails(context),
        child: Container(
          color: const Color(0xFFF8F9FB),
          child: ContactRow(contact: contact),
        ),
      ),
    );
  }
}




// Widget _buildContactList(List<Contact> contacts) {
//   return ListView.builder(
//     key: PageStorageKey(contacts.hashCode),
//     shrinkWrap: true,
//     physics: NeverScrollableScrollPhysics(),
//     itemCount: contacts.length,
//     itemBuilder: (context, index) {
//       final contact = contacts[index];
//       return InkWell(
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => ContactDetailsPage(contact: contact),
//             ),
//           );
//         },
//         child: ContactRow(contact: contact),
//       );
//     },
//   );
// }

//       body: TabBarView(
//         controller: _tabController,
//           children: [
//       SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         child: Column(
//           children: [
//             ListView.builder(
//                 key: PageStorageKey('my-tab-1'),
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: _contactListNumberPeople,
//                 itemBuilder: (BuildContext context, int index) {
//                   String contactFirstName = _faker.person.firstName();
//                   String contactLastName = _faker.person.lastName();
//                   String domainName = _faker.internet.domainName();

//                   Contact thisPerson = Contact(
//                     name: contactFirstName,
//                     surname: contactLastName,
//                     phone: fakeAlgerianPhoneNumber(),
//                     email: Utils.createEmail(
//                         contactFirstName, contactLastName, domainName),
//                     address: _faker.address.streetAddress(),
//                     city: _faker.address.city(),
//                     username: Utils.createUsername(
//                         contactFirstName, contactLastName),
//                     company: _faker.company.name(),
//                   );

//                   // return ContactRow(contact: thisPerson);
//                    return InkWell(
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ContactDetailsPage(contact: thisPerson),
//       ),
//     );
//   },
//   child: ContactRow(contact: thisPerson),
// );
//                 })
//           ],
//         ),
//       ),
//        SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         child: Column(
//           children: [
//             ListView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 itemCount: _contactListNumberPeople,
//                 itemBuilder: (BuildContext context, int index) {
//                   String contactFirstName = _faker.person.firstName();
//                   String contactLastName = _faker.person.lastName();
//                   String domainName = _faker.internet.domainName();

//                   Contact thisPerson = Contact(
//                     name: contactFirstName,
//                     surname: contactLastName,
//                     phone: fakeAlgerianPhoneNumber(),
//                     email: Utils.createEmail(
//                         contactFirstName, contactLastName, domainName),
//                     address: _faker.address.streetAddress(),
//                     city: _faker.address.city(),
//                     username: Utils.createUsername(
//                         contactFirstName, contactLastName),
//                     company: _faker.company.name(),
//                   );

//                   // return ContactRow(contact: thisPerson);
//                   return InkWell(
//   onTap: () {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ContactDetailsPage(contact: thisPerson),
//       ),
//     );
//   },
//   child: ContactRow(contact: thisPerson),
// );
//                 })
//           ],
//         ),
//       ),
//           ],
//       ),

 //  appBar: AppBar(
      //   backgroundColor: Colors.white,
      //     // title: Text('Contacts'),
      //     automaticallyImplyLeading: false,
      //     bottom: TabBar(
      //       tabs: [
      //         Tab(text: 'Clients'),
      //         Tab(text: 'Prospects'),
      //       ],
      //     ),
      //   ),
    // Scaffold(
    //   appBar: AppBar(
    //     actions: [
    //       Icon(
    //         Icons.search,
    //         size: 26,
    //       ),
    //       Padding(
    //         padding: const EdgeInsets.symmetric(horizontal: 16),
    //         child: Icon(
    //           Icons.more_vert,
    //           size: 26,
    //         ),
    //       ),
    //     ],
    //     elevation: 0,
    //     backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    //     title: Text(widget.title),
    //   ),


               // SingleChildScrollView(
            //   scrollDirection: Axis.horizontal,
            //   child: Row(
            //     mainAxisSize: MainAxisSize.max,
            //     children: <Widget>[
            //       SizedBox(
            //         width: 20,
            //       ),
            //       FavAvatar(
            //           link:
            //               "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/00/001ccef182d7504961fb1bed6593a58cc5dba110_full.jpg"),
            //       FavAvatar(
            //           link:
            //               "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/40/405eb712c10aab48663509ed57163039119e4341_full.jpg"),
            //       FavAvatar(
            //           link:
            //               "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/40/40a7ac4651bbbd49866138add9f1d346ca35f423_full.jpg"),
            //       FavAvatar(
            //           link:
            //               "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/40/40a14c570f7883538ffa9948be79664df3c30283_full.jpg"),
            //       FavAvatar(
            //           link:
            //               "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/46/46cfbb595c45beb5f1c8a30d6cb31bf91685a9fe_full.jpg"),
            //       FavAvatar(
            //           link:
            //               "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/20/207fe77523d657080fecf6fbe68d8ca66fe52553_full.jpg"),
            //       FavAvatar(
            //           link:
            //               "https://steamcdn-a.akamaihd.net/steamcommunity/public/images/avatars/58/5860b7c464f4f8da96e616eb7b50e25ab32f915e_full.jpg"),
            //     ],
            //   ),
            // ),
            // Row(
            //   children: [
            //     Padding(
            //       padding:
            //           const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            //       child: Text(
            //         "Contacts",
            //         style: Theme.of(context).textTheme.titleLarge,
            //       ),
            //     ),
            //   ],
            // ),

              // ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   child: const Icon(Icons.person_add_alt_1),

          // Scaffold(
        // appBar: AppBar(
        //   title: Text('Contacts'),
        //   bottom: TabBar(
        //     tabs: [
        //       Tab(text: 'Clients'),
        //       Tab(text: 'Prospects'),
        //     ],
        //   ),
        // ),
        // body: TabBarView(
        //   children: [
    //            showDialog(
//       context: context,
//       barrierDismissible: true, // prevent closing while loading
//      builder: (context) => const Center(
//   child: SizedBox(
//     height: 50,
//     width: 50,
//     child: CircularProgressIndicator(
//       strokeWidth: 4,
//       valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
//     ),
//   ),
// ),

//     );

//    try {
//       // Simulate loading or fetch your actual data here
//       await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
//     } finally {
//       // Ensure the loading dialog closes
//       Navigator.of(context, rootNavigator: true).pop();
//     }

//     // Use pushReplacement if you don't want to return back, or push if you do
//     // Navigator.of(context).pop(); // Close the dialog
//   await Future.delayed(const Duration(milliseconds: 100));
//    Navigator.of(context).push(PageRouteBuilder(
//   pageBuilder: (_, __, ___) => ContactDetailsPage(contact: contact),
//   transitionsBuilder: (_, animation, __, child) {
//     return FadeTransition(opacity: animation, child: child);
//   },
// ));
  // Future.delayed(Duration.zero, () {
  //         Navigator.push(
  //           context,
  //           MaterialPageRoute(
  //             builder: (context) => ContactDetailsPage(contact: contact),
  //           ),
  //         );
  //       },
  // );