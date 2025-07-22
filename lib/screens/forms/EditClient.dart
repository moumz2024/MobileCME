import 'package:flutter/material.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import '../menu/map/mappicker.dart';


class ModifEntrepriseClient extends StatefulWidget {
  @override
  _ModifEntrepriseClientState createState() => _ModifEntrepriseClientState();
}

class _ModifEntrepriseClientState extends State<ModifEntrepriseClient> {
  final _formKey = GlobalKey<FormState>();
  // final TextEditingController nameController = TextEditingController(text: "Rick Grimes");
  final TextEditingController phoneController = TextEditingController();
  // final TextEditingController emailController = TextEditingController(text: "hey@rickgrimes.com");
  // final TextEditingController websiteController = TextEditingController(text: "rickgrimes.com");

   final TextEditingController companyNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  // final DropDownController wilayaController = TextEditingController();
  // final TextEditingController communeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController nrcController = TextEditingController();
  final TextEditingController nifController = TextEditingController();

 int _currentStep = 0;

 

   final form = FormGroup({
    'companyName': FormControl<String>(validators: [Validators.required]),
    'address': FormControl<String>(validators: [Validators.required]),
    'wilaya': FormControl<String>(validators: [Validators.required]),
    'commune': FormControl<String>(validators: [Validators.required]),
    'phoneNumber': FormControl<String>(validators: [Validators.required, Validators.pattern(r'^\+?[0-9]{10,15}$')]),
    'email': FormControl<String>(validators: [Validators.required, Validators.email]),
    'category': FormControl<String>(validators: [Validators.required]),
    'legalForm': FormControl<String>(validators: [Validators.required]),
    'sector': FormControl<String>(validators: [Validators.required]),
    'subSector': FormControl<String>(validators: [Validators.required]),
    'rcNumber': FormControl<String>(),
    'nif': FormControl<String>(),
  });
  List<String> wilayas = ['Alger', 'Oran', 'Constantine'];
  List<String> communes = ['Commune 1', 'Commune 2', 'Commune 3'];
  List<String> categories = ['National', 'Multinational', 'Étranger', 'Gouvernementale'];
  List<String> sectors = ['Agriculture', 'Industry', 'Services'];
  List<String> subSectors = ['Subsector 1', 'Subsector 2'];
  List<String> legalForms = ['SARL', 'SPA', 'EURL', 'SNC', 'GIE'];

List<String> options = ['Apple', 'Banana', 'Cherry'];
String? selectedValue;
String? selectedWilaya;
String? selectedCommune;
String? selectedCategory;
String? selectedLegalForm;
String? selectedSector;
String? selectedSubSector;
bool NotSelected =false;
bool _allFieldsFilled = false;

  void _checkFieldsFilledCase0() {
    final isFilled = companyNameController.text.isNotEmpty &&
                     addressController.text.isNotEmpty &&
                     (selectedWilaya != null) &&
                     (selectedCommune != null);
                    //  communeController.text.isNotEmpty;
    setState(() {
      _allFieldsFilled = isFilled;
    });
  }

  void _checkFieldsFilledCase1() {
    final isFilled = 
                     emailController.text.isNotEmpty &&
                     phoneController.text.isNotEmpty;
    setState(() {
      _allFieldsFilled = isFilled;
    });
  }
  void _checkFieldsFilledCase2() {
    final isFilled = 
                     (selectedCategory!= null) &&
                     (selectedLegalForm!= null) &&
                     (selectedSector!= null) &&
                     (selectedSubSector!= null);
    setState(() {
      _allFieldsFilled = isFilled;
    });
  }
  void _checkFieldsFilledCase3() {
    final isFilled = nrcController.text.isNotEmpty &&
                     nifController.text.isNotEmpty;
                     
    setState(() {
      _allFieldsFilled = isFilled;
    });
  }

  @override
  void initState() {
    super.initState();
    companyNameController.addListener(_checkFieldsFilledCase0);
    addressController.addListener(_checkFieldsFilledCase0);   
    emailController.addListener(_checkFieldsFilledCase1);
    phoneController.addListener(_checkFieldsFilledCase1);
    nrcController.addListener(_checkFieldsFilledCase3);
    nifController.addListener(_checkFieldsFilledCase3);
  }

  @override
  void dispose() {
    companyNameController.dispose();
    addressController.dispose();
     emailController.dispose();
    phoneController.dispose();
    nrcController.dispose();
    nifController.dispose();
    // wilayaController.dispose();
    // communeController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    return SafeArea(
      top: false, // 👈 disables top padding
    child:
    Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: PreferredSize(
    preferredSize: Size.fromHeight(kToolbarHeight),
    child: Material(
      elevation: 6,
      shadowColor: Colors.black.withOpacity(0.3),
      child:AppBar(
        elevation: 0, // default is 4; increase for stronger shadow
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // <- disables leading icon
  //       leading: IconButton(
  //   icon: Icon(Icons.arrow_back, color: Colors.black),
  //   onPressed: () {
  //     FocusScope.of(context).unfocus(); // ⬅️ Close the keyboard
  //     Navigator.of(context).pop();      // ⬅️ Then navigate back
  //   },
  // ),
        title: Padding(
          padding: EdgeInsets.symmetric(vertical:15),
        child:ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Initicon(
                text: "Asma AID",
                size: 40,
                style: TextStyle(fontSize: 14,),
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
      body: Column(
        children: [
          SizedBox(height:20),
          // Stepper Header
                    EasyStepper(
            activeStep: _currentStep,
            // lineStyle: LineStyle.,
            stepRadius: 20,
            stepShape: StepShape.circle,
            activeStepBorderColor: Colors.grey.shade400,//Color(0xFF4169E1),
            finishedStepBorderColor: Colors.green,
            finishedStepBackgroundColor: Colors.green,
            finishedStepTextColor: Colors.green,
            finishedStepIconColor:Colors.white,
            activeStepIconColor: Colors.white,
            activeStepBackgroundColor: Colors.grey.shade400,
            activeStepTextColor: Colors.grey.shade400,
            internalPadding: 10,
            showLoadingAnimation: false,
            steps: [
              EasyStep(
                title: 'Base',
                icon: Icon(Icons.my_location_outlined),
              ),
              EasyStep(
                title: 'Contact',
                icon: Icon(Icons.contact_phone),
              ),
              EasyStep(
                title: 'Business',
                icon: Icon(Icons.business_center),
              ),
              EasyStep(
                title: 'Legal',
                icon: Icon(Icons.gavel),
              ),
            ],
            onStepReached: (index) => setState(() => _currentStep = index),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child:Theme(
  data: Theme.of(context).copyWith(
    colorScheme: ColorScheme.light(
      primary: Colors.green, // color for active step
    ),
  ),
  child:
                 _buildStepContent(),
                ),
              )
            ),
          ),
Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  _allFieldsFilled =false;
                    if (_currentStep < 3) {
                      setState(() {
                        _currentStep++;
                      });
                    } else {
                      // maybe submit
                    }
                  },
                style: ElevatedButton.styleFrom(
                  backgroundColor: _allFieldsFilled  ? Colors.green : Colors.grey.shade400,//Color(0xFF4169E1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Continuer", style: TextStyle(fontSize: 16, color: _allFieldsFilled  ? Colors.white :Colors.grey.shade600,)),
              ),
            ),
          ),
        ],
      ),
    //   bottomNavigationBar:      SafeArea(
    // child:     
    //       ),
    ),
    );
  }

 Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return 
              ListView(
                children: [
                  Text("Informations de Base", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Aidez-nous à mettre à jour le client en partageant quelques informations de base."),
                  SizedBox(height: 25),
                  _buildTextField("Entreprise", companyNameController, false, prefixIcon: Icon(Icons.business)),
                  SizedBox(height: 16),
                  _buildTextField("Adresse", addressController, false, prefixIcon: Icon(Icons.location_city)),
                  // _buildPhoneField(),
                  SizedBox(height: 16),
                  _buildDropdownField("Wilaya",wilayas,false, Icon(Icons.place),selectedWilaya, (value) {
  setState(() {
    selectedWilaya = value;
    _checkFieldsFilledCase0();
  });
}),
                  // _buildTextField("Wilaya", wilayaController, false, prefixIcon: Icon(Icons.place)),
                  SizedBox(height: 16),
                   _buildDropdownField("Commune",communes,false, Icon(Icons.map), selectedCommune, (value) {
  setState(() {
    selectedCommune = value;
    _checkFieldsFilledCase0();
  });
}),
SizedBox(height: 16),
LocationFormScreen(),
                  // _buildTextField("Commune", communeController, false, prefixIcon: Icon(Icons.map)),
                ],
              // ),
              );
      case 1:
        return 
              ListView(
                children: [
                  Text("Informations Personnelles", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Aidez-nous à mettre à jour le client en partageant quelques informations personnelles."),
                  SizedBox(height: 25),
                  _buildPhoneField(),
                  SizedBox(height: 16),
                  _buildTextField("Email", emailController, false, prefixIcon: Icon(Icons.email)),
                ],
              // ),
              );
      case 2:
        return 
              ListView(
                children: [
                  Text("Informations sur l'Entreprise", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Aidez-nous à mettre à jour le client en partageant quelques informations sur l'entreprise."),
                  SizedBox(height: 25),
                  _buildDropdownField("Catégorie", categories, false,  Icon(Icons.category),selectedCategory, (value) {
  setState(() {
    selectedCategory = value;
    _checkFieldsFilledCase2();
  });
}),
                  SizedBox(height: 16),
                  _buildDropdownField("Forme Légale", legalForms, false,  Icon(Icons.note),selectedLegalForm, (value) {
  setState(() {
    selectedLegalForm = value;
    _checkFieldsFilledCase2();
  });
}),
                  // _buildPhoneField(),
                  SizedBox(height: 16),
                  _buildDropdownField("Secteur",sectors,false, Icon(Icons.subject),selectedSector, (value) {
  setState(() {
    selectedSector = value;
    _checkFieldsFilledCase2();
  });
}),
                  // _buildTextField("Wilaya", wilayaController, false, prefixIcon: Icon(Icons.place)),
                  SizedBox(height: 16),
                   _buildDropdownField("Sous-Secteur",subSectors,false, Icon(Icons.subject_outlined),selectedSubSector, (value) {
  setState(() {
    selectedSubSector = value;
    _checkFieldsFilledCase2();
  });
}),
                  // _buildTextField("Commune", communeController, false, prefixIcon: Icon(Icons.map)),
                ],
              // ),
              );
      case 3:
        return 

              ListView(
                children: [
                  Text("Informations Juridiques", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Aidez-nous à mettre à jour le client en partageant quelques informations juridiques."),
                  SizedBox(height: 25),
                  _buildTextField("Numéro Registre de commerce", nrcController, false, prefixIcon: Icon(Icons.numbers)),
                  SizedBox(height: 16),
                  _buildTextField("NIF", nifController, false, prefixIcon: Icon(Icons.format_list_numbered)),
                ],
              // ),
              );
      default:
        return SizedBox();
    }
  }

  Widget _buildStepCircle(int number, bool active) {
    return CircleAvatar(
      radius: 16,
      backgroundColor: active ? Color(0xFF4169E1) : Colors.grey[300],
      child: Text('$number', style: TextStyle(color: active ? Colors.white : Colors.black)),
    );
  }

  Widget _buildLine() {
    return Container(
      width: 30,
      height: 1,
      color: Colors.grey,
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, bool showCheckIcon, {Widget? prefixIcon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: prefixIcon,
            
            // suffixIcon: showCheckIcon ? Icon(Icons.check_circle, color: Colors.green) : null,
            border: OutlineInputBorder(
              // borderRadius: BorderRadius.circular(8)
              ),
          ),
          cursorColor: Colors.green,
          validator: (value) =>
                    value != null && value.isNotEmpty ? null : 'Champ obligatoire',
              
        ),
      ],
    );
  }

Widget _buildDropdownField(String labelText, List<String> items, bool showCheckIcon, Icon prefixIcon,String? selectedValue, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
                DropdownButtonFormField2<String>(
                  
              isExpanded: true,
              decoration: InputDecoration(
                fillColor: Colors.white,
                // Add Horizontal padding using menuItemStyleData.padding so it matches
                // the menu padding when button's width is not specified.
                labelText: labelText,
                prefixIcon: prefixIcon,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                border: OutlineInputBorder(
                  // borderRadius: BorderRadius.circular(8),
                ),
                // Add more decoration..
              ),
              // hint: const Text(
              //   'Select Your Wilaya',
              //   style: TextStyle(fontSize: 14),
              // ),
              items: items
                  .map((item) => DropdownMenuItem<String>(
                        value: item,
                        child: 
                        Text(
                          item,
                          style: const TextStyle(
                            fontSize: 14,
                          ),
                        ),
                         
                      ))
                  .toList(),
              validator: (value) =>
                    value != null && value.isNotEmpty ? null : 'Champ obligatoire',
              onChanged: onChanged,

              onSaved: (value) {
                selectedValue = value.toString();
              },
              buttonStyleData: const ButtonStyleData(
                padding: EdgeInsets.only(right: 8),
              ),
              iconStyleData: const IconStyleData(
                icon: Icon(
                  Icons.arrow_drop_down,
                  color: Colors.black45,
                ),
                iconSize: 24,
              ),
              // dropdownStyleData: DropdownStyleData(
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(8),
              //   ),
              // ),
              // menuItemStyleData: const MenuItemStyleData(
              //   padding: EdgeInsets.symmetric(horizontal: 16),
              // ),
            ),
      ],
    );
  }

  Widget _buildPhoneField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: "Numéro de Téléphone",
                  prefixIcon: Icon(Icons.phone),
                  prefixText: "+213 ",
                  // suffixIcon: Icon(Icons.check_circle, color: Colors.green),
                  border: OutlineInputBorder(
                    // borderRadius: BorderRadius.circular(8)
                    ),
                  
                ),
                cursorColor: Colors.green,
                validator: (value) =>
                    value != null && value.isNotEmpty ? null : 'Champ obligatoire',
              ),
      ],
    );
  }
}
