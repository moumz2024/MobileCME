import 'package:flutter/material.dart';
import 'package:flutter_contacts_service/flutter_contacts_service.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactsPage extends StatefulWidget {
  @override
  _ContactsPageState createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> with AutomaticKeepAliveClientMixin  {
  @override
  bool get wantKeepAlive => true;
  List<ContactInfo> _contacts = [];

  @override
  void initState() {
    super.initState();
    _fetchContacts();
  }

 Future<void> _fetchContacts() async {
  print("Requesting permission...");
  if (await requestContactPermission()) {
    print("Permission granted");
    try {
      List<ContactInfo> contacts = await FlutterContactsService.getContacts();
      print("Contacts fetched: ${contacts.length}");
      setState(() {
        _contacts = contacts;
      });
    } catch (e) {
      print("Error fetching contacts: $e");
    }
  } else {
    print("Permission denied");
  }
}

  Future<bool> requestContactPermission() async {
    var status = await Permission.contacts.status;
    if (!status.isGranted) {
      await Permission.contacts.request();
      status = await Permission.contacts.request();
    }
    return status.isGranted;
  }
Set<ContactInfo> _selectedContacts = {};

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false, // 👈 disables top padding
    child:
    Scaffold(
      appBar: PreferredSize(
    preferredSize: Size.fromHeight(kToolbarHeight),
    child: Material(
      elevation: 6,
      shadowColor: Colors.black.withOpacity(0.3),
      child:AppBar(
        elevation: 0, // default is 4; increase for stronger shadow
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // <- disables leading icon
        title: Padding(
          padding: EdgeInsets.symmetric(vertical:15),
        child:ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Initicon(
                text: "Asma AID",
                size: 40,
                style: TextStyle(fontSize: 12,),
                backgroundColor: Colors.green,
              ),
          title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
          subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
        ),
        ),
      ),
    ),
      ),
      backgroundColor: Color(0xFFF8F9FB),
      body: _contacts.isEmpty
          ? Center(child: CircularProgressIndicator(color: Colors.green,))
          : ListView.builder(
  itemCount: _contacts.length,
  itemBuilder: (context, index) {
  final contact = _contacts[index];
  final phone = contact.phones?.isNotEmpty == true
      ? contact.phones!.first.value
      : 'No phone';
  final isSelected = _selectedContacts.contains(contact);
  final name = contact.displayName ?? 'No Name';

  return  ListTile(
      leading: Initicon(
        text: name,
        size: 40,
        backgroundColor: Colors.green.shade400,
        style: TextStyle(color: Colors.white),
      ),
      title: Text(name, style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text("Mobile ${phone}" ?? ''),
      trailing: Checkbox(
        value: isSelected,
        activeColor: Colors.green,
        onChanged: (bool? value) {
          setState(() {
            if (value == true) {
              _selectedContacts.add(contact);
            } else {
              _selectedContacts.remove(contact);
            }
          });
        },
      ),
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedContacts.remove(contact);
          } else {
            _selectedContacts.add(contact);
          }
        });
      },
  );
},
),

bottomNavigationBar: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
    print('Selected Contacts:');
    for (var c in _selectedContacts) {
      print(c.displayName);
    }
  
                  },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _contacts.isEmpty  ? Colors.grey.shade400 : Colors.green,//Color(0xFF4169E1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Importer", style: TextStyle(fontSize: 16, color: _contacts.isEmpty  ? Colors.grey.shade600 : Colors.white,)),
              ),
            ),
          ),
    ),
    );
  }
}
