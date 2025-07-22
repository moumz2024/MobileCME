import 'package:flutter/material.dart';
import 'package:easy_stepper/easy_stepper.dart';
import 'package:reactive_forms/reactive_forms.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter_initicon/flutter_initicon.dart';


class ModifContact extends StatefulWidget {
  @override
  _ModifContactState createState() => _ModifContactState();
}

class _ModifContactState extends State<ModifContact> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController FnameController = TextEditingController(text: "test");
  final TextEditingController LnameController = TextEditingController(text: "test");
  final TextEditingController phoneController = TextEditingController(text: "661208668");
  final TextEditingController fonctionController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

 int _currentStep = 0;
  List<String> entreprises = ['Huawei', 'Condor', 'Cosider', 'Cevital','ABC Bank'];

String? selectedEntreprise;
bool _allFieldsFilled = false;

  void _checkFieldsFilledCase0() {
    final isFilled = FnameController.text.isNotEmpty &&
                     LnameController.text.isNotEmpty;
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
                     (selectedEntreprise!= null) &&
                     fonctionController.text.isNotEmpty;
    setState(() {
      _allFieldsFilled = isFilled;
    });
  }
  
  @override
  void initState() {
    super.initState();
    FnameController.addListener(_checkFieldsFilledCase0);
    LnameController.addListener(_checkFieldsFilledCase0);   
    emailController.addListener(_checkFieldsFilledCase1);
    phoneController.addListener(_checkFieldsFilledCase1);
    fonctionController.addListener(_checkFieldsFilledCase2);
   
  }

  @override
  void dispose() {
    FnameController.dispose();
    LnameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    fonctionController.dispose();
    super.dispose();
  }



  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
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
                title: 'Personnel',
                icon: Icon(Icons.account_circle),
              ),
              EasyStep(
                title: 'Contact',
                icon: Icon(Icons.contact_phone),
              ),
              EasyStep(
                title: 'Business',
                icon: Icon(Icons.business_center),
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
                    if (_currentStep < 2) {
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
          )
        ],
      ),
    ),
    );
  }

 Widget _buildStepContent() {
    switch (_currentStep) {
      case 0:
        return 
        // Form(
        //   key: _formKey,
        //   // onChanged: _validate,
        //   autovalidateMode: AutovalidateMode.onUserInteraction,
              // child: 
              ListView(
                children: [
                  Text("Informations Personnelles", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Aidez-nous à mieux connaître le contact en partageant quelques informations personnelles."),
                  SizedBox(height: 25),
                  _buildTextField("Nom", LnameController, false, prefixIcon: Icon(Icons.account_circle_outlined)),
                  SizedBox(height: 16),
                  _buildTextField("Prénom", FnameController, false, prefixIcon: Icon(Icons.account_box_outlined)),
                ],
              // ),
              );
      case 1:
        return 
        // Form(
        //   key: _formKey,
        //   // onChanged: _validate,
        //   autovalidateMode: AutovalidateMode.onUserInteraction,
        //       child: 
              ListView(
                children: [
                  Text("Contacts", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Aidez-nous à mieux connaître le contactt en partageant quelques coordonnées."),
                  SizedBox(height: 25),
                  _buildPhoneField(),
                  SizedBox(height: 16),
                  _buildTextField("Email", emailController, false, prefixIcon: Icon(Icons.email)),
                ],
              // ),
              );
      case 2:
        return 
        // Form(
        //   key: _formKey,
        //   // onChanged: _validate,
        //   autovalidateMode: AutovalidateMode.onUserInteraction,
        //       child: 
              ListView(
                children: [
                  Text("Informations sur l'Entreprise", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("Aidez-nous à mieux connaître le contact en partageant quelques informations sur l'entreprise."),
                  SizedBox(height: 25),
                  _buildDropdownField("Entreprise", entreprises, false,  Icon(Icons.business),selectedEntreprise, (value) {
  setState(() {
    selectedEntreprise = value;
    _checkFieldsFilledCase2();
  });
}),
                  SizedBox(height: 16),
                   _buildTextField("Fonction", fonctionController, false, prefixIcon: Icon(Icons.category)),
                ],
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
        // RichText(
        //   text: TextSpan(
        //     text: label,
        //     style: TextStyle(color: Colors.black),
        //     children: [
        //       TextSpan(text: " *", style: TextStyle(color: Colors.red)),
        //     ],
        //   ),
        // ),
        // SizedBox(height: 4),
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
    //            (value) {
    //             setState(() {
    //   selectedValue = value;
      
    // });
    //             _checkFieldsFilledCase0();
    //             //Do something when selected item is changed.
    //           },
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
        // RichText(
        //   text: TextSpan(
        //     text: "Phone number",
        //     style: TextStyle(color: Colors.black),
        //     children: [TextSpan(text: " *", style: TextStyle(color: Colors.red))],
        //   ),
        // ),
        // SizedBox(height: 4),
        // Row(
        //   children: [
        //     // Container(
        //     //   padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        //     //   decoration: BoxDecoration(
        //     //     border: Border.all(color: Colors.grey),
        //     //     borderRadius: BorderRadius.circular(8),
        //     //   ),
        //     //   child: Row(
        //     //     children: [
        //     //       Icon(Icons.flag, size: 18),
        //     //       SizedBox(width: 6),
        //     //       Text("ID"),
        //     //       Icon(Icons.arrow_drop_down),
        //     //     ],
        //     //   ),
        //     // ),
        //     // SizedBox(width: 8),
        //     Expanded(
        //       child: TextFormField(
        //         controller: phoneController,
        //         keyboardType: TextInputType.phone,
        //         decoration: InputDecoration(
        //           prefixIcon: Icon(Icons.phone),
        //           prefixText: "+213 ",
        //           suffixIcon: Icon(Icons.check_circle, color: Colors.green),
        //           border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        //         ),
        //       ),
        //     )
        //   ],
        // ),
      ],
    );
  }
}
