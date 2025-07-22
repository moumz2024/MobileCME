import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:flutter_initicon/flutter_initicon.dart';

class EtatEntreprise extends StatefulWidget {
  @override
  State<EtatEntreprise> createState() => _EtatEntrepriseState();
}

class _EtatEntrepriseState extends State<EtatEntreprise> {
  int _currentStep = 0;
  String? selectedProspect;
  String? selectedEtat;

  final List<String> prospects = ['prospect 1', 'prospect 2', 'prospect 3'];
  final List<String> etats = ['Intéressé','Non intéressé','Non abouti','Prospect','Client'];

  bool get isStepValid {
    if (_currentStep == 0) return selectedProspect != null;
    if (_currentStep == 1) return selectedEtat != null;
    return false;
  }

  void _continue() {
    if (_currentStep < 1 && isStepValid) {
      setState(() => _currentStep++);
    } else if (_currentStep == 1 && isStepValid) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Vous avez changé l\'état d\'une entreprise!')));
    }
  }

  void _cancel() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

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
        // automaticallyImplyLeading: false,
        // title: Image.asset('assets/images/mobilis.png', width: 100,),
        //adjust the padding as you want
        // shadowColor: Colors.black.withOpacity(0.3),
        elevation: 0, // default is 4; increase for stronger shadow
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // <- disables leading icon
        title: 
        // ListTile(
        //   contentPadding: EdgeInsets.zero,
          // leading: 
          Padding(
          padding: EdgeInsets.symmetric(vertical:15),
        child:ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Initicon(
                text: "Asma AID",
                size: 40,
                style: TextStyle(fontSize: 14,),
                backgroundColor: Colors.green,
              ),
          // Image.asset("assets/images/prospectra.png", width:screenSize.width*0.4),
  //         Container(
  // decoration: BoxDecoration(
  //   color: Colors.green, // Set your background color here
  //   shape: BoxShape.circle,
  // ),
  // child:
  //         ProfilePicture(
  //           name: 'Asma AID',
  //           role: 'Commercial',
  //           radius: 20,
  //           fontsize: 12,
  //           tooltip: true,
  //           bgColor:Colors.green,
  //           // backgroundColor:Colors.green,
  //         ),
  //         ),
          // CircleAvatar(
          //   backgroundColor: Colors.grey.shade200,
          //   child: Icon(Icons.person, color: Colors.green),
          // ),
          title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
          subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
        ),
          ),
        // backgroundColor: Colors.white,
        // elevation: 1,
        // toolbarHeight: 72,
      ),
    ),
      ),
      backgroundColor: Color(0xFFF8F9FB),
      body:  
      Padding(
        padding: EdgeInsets.symmetric(vertical: 25),
      child:Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child:
    Row(
      children: [
        Icon(Icons.info_outline, size: 32, color: Colors.green),
        SizedBox(width: 8),
        Text(
          "Nouvel état!",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    ),
    ),
    SizedBox(height: 8),
    Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child:
    Text(
      'Une entreprise a changé d\'état aujourd\'hui ! Veuillez le mettre à jour maintenant.',
      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
    ),
    ),
    SizedBox(height: 24),
      // ListView(
      //           children: [
      //             SizedBox(height: 25),
      //              Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 16),
      //       // child:Icon(Icons)
      //       ),
      //             Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 16),
      //       child:
      //             Text("Un lead nous a rejoint aujourd'hui !", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),),
      //             SizedBox(height: 4),
      //             Padding(
      //       padding: const EdgeInsets.symmetric(horizontal: 16),
      //       child:
      //             Text("Changer l'état du lead intéréssé en client maintenant."),),
      //             SizedBox(height: 15),
      
      Theme(
  data: Theme.of(context).copyWith(
    colorScheme: ColorScheme.light(
      primary: Colors.green, // color for active step
    ),
  ),
  child:
      Stepper(
        type: StepperType.vertical,
        currentStep: _currentStep,
        onStepContinue: isStepValid ? _continue : null,
        onStepCancel: _cancel,
        onStepTapped: (index) => setState(() => _currentStep = index),
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Row(
              children: [
                ElevatedButton(
                  onPressed: details.onStepContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isStepValid ? Colors.green : Colors.white,
                    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8), // 👈 Set your custom radius here
    ),
                  ),
                  child: Text(_currentStep == 1 ? 'Terminer' : 'Suivant', style: TextStyle(color: Colors.white),),
                ),
                const SizedBox(width: 8),
                if (_currentStep > 0)
                  TextButton(
                    onPressed: details.onStepCancel,
                    child: const Text('Précédent', style: TextStyle(color: Colors.green),),
                  ),
              ],
            ),
          );
        },
        steps: [
          Step(
            title: Text('Entreprise'),
            isActive: _currentStep >= 0,
            state: selectedProspect != null ? StepState.complete : StepState.indexed,
            content: Padding(
              padding: EdgeInsets.all(5),
            child:DropdownButtonFormField2<String>(
              value: selectedProspect,
              isExpanded: true,
              decoration: InputDecoration(
                fillColor: Colors.white,
                labelText: 'Selectionner une entreprise',
                border: OutlineInputBorder(),
              ),
              items: prospects.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
              onChanged: (value) => setState(() => selectedProspect = value),
              validator: (value) => value == null ? 'Champ obligatoire' : null,
            ),
            ),
          ),
          Step(
            title: Text('Etat'),
            isActive: _currentStep >= 1,
            state: selectedEtat != null ? StepState.complete : StepState.indexed,
            content: Padding(
              padding: EdgeInsets.all(5),
            child:DropdownButtonFormField2<String>(
              value: selectedEtat,
              isExpanded: true,
              decoration: InputDecoration(
                filled:true,
                fillColor: Colors.white,
                labelText: 'Sélectionner un état',
                border: OutlineInputBorder(),
              ),
              items: etats.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
              onChanged: (value) => setState(() => selectedEtat = value),
              validator: (value) => value == null ? 'Champ obligatoire' : null,
            ),
          ),
          ),
        ],
      ),
      ),
                ],
      ),
      ),
    ),
    );
  }
}
