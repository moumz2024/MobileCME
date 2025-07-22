import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/calendar/models/customevent.dart';
import 'package:flutter_initicon/flutter_initicon.dart';
import 'package:intl/intl.dart';

class EventModifyScreen extends StatefulWidget {
  final CustomEvent event; // ✅ Add this

  EventModifyScreen({Key? key, required this.event}) : super(key: key); // ✅ Constructor

  @override
  _EventModifyScreenState createState() => _EventModifyScreenState();
}

class _EventModifyScreenState extends State<EventModifyScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  late TextEditingController _dateController;
  late TextEditingController _startTimeController;
  late TextEditingController _endTimeController;

  DateTime _selectedDate = DateTime(2022, 8, 24);
  TimeOfDay _startTime = TimeOfDay(hour: 13, minute: 0);
  TimeOfDay _endTime = TimeOfDay(hour: 15, minute: 0);

  @override
  void initState() {
    super.initState();
     final DateTime eventStartTime = widget.event.startTime;
     final DateTime eventEndTime = widget.event.endTime;
// Set the initial date and time
  _selectedDate = DateTime(eventStartTime.year, eventStartTime.month, eventStartTime.day);
  _startTime = TimeOfDay(hour: eventStartTime.hour, minute: eventStartTime.minute);
  _endTime = TimeOfDay(hour: eventEndTime.hour, minute: eventEndTime.minute); // Optional logic

// Initialize controllers with formatted values
  _titleController.text = widget.event.title;
  _descriptionController.text = widget.event.description ?? '';

  _dateController = TextEditingController(
    text: DateFormat('EEEE, d MMMM yyyy').format(_selectedDate),
  );

  _startTimeController = TextEditingController(
    text: formatTimeOfDay(_startTime),
  );

  _endTimeController = TextEditingController(
    text: formatTimeOfDay(_endTime),
  );

    // _dateController = TextEditingController();//text: DateFormat('EEEE, d MMMM yyyy').format(_selectedDate)
    // _startTimeController = TextEditingController();//text: formatTimeOfDay(_startTime)
    // _endTimeController = TextEditingController();//text: formatTimeOfDay(_endTime)
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dateController.dispose();
    _startTimeController.dispose();
    _endTimeController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('EEEE, d MMMM yyyy').format(picked);
      });
    }
  }

 Future<void> _pickTime({required bool isStart}) async {
  final picked = await showTimePicker(
    context: context,
    initialTime: isStart ? _startTime : _endTime,
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(
            primary: Color(0xFF3FAE2A),
            onPrimary: Colors.white,
            // onSurface: Colors.black,
          ),
          timePickerTheme: TimePickerThemeData(
            backgroundColor: Colors.white,
            // hourMinuteTextColor: Colors.black,
            dialBackgroundColor: Colors.green.shade50,
            // shape: RoundedRectangleBorder(
            //   borderRadius: BorderRadius.circular(8),
            // ),
          ),
          dialogTheme: DialogThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(-20), // <-- Your custom radius
          ),
        ),
        ),
        child: child!,
      );
    },
  );

  if (picked != null) {
    setState(() {
      if (isStart) {
        _startTime = picked;
        _startTimeController.text = formatTimeOfDay(picked);
      } else {
        _endTime = picked;
        _endTimeController.text = formatTimeOfDay(picked);
      }
    });
  }
}

  String formatTimeOfDay(TimeOfDay time) {
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('HH:mm').format(dt);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
  preferredSize: Size.fromHeight(kToolbarHeight),
  child: Material(
    elevation: 6,
    shadowColor: Colors.black.withOpacity(0.3),
    child: AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      title: Padding(
        padding: EdgeInsets.symmetric(vertical: 15),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Initicon(
            text: "Asma AID",
            size: 40,
            style: TextStyle(fontSize: 14),
            backgroundColor: Colors.green,
          ),
          title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
          subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
        ),
      ),
      actions: [
        IconButton(
          icon: Icon(Icons.save, color: Colors.black87),
          tooltip: 'Save Event',
          onPressed: () {
             ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text("Event saved successfully !"),
      duration: Duration(seconds: 5),
    ),
  );

          },
        ),
      ],
    ),
  ),
),
 backgroundColor: Color(0xFFF8F9FB),
      resizeToAvoidBottomInset: true, // ✅ This allows body to resize when keyboard appears
  body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel("Title"),
            _buildRoundedTextField(_titleController),

            SizedBox(height: 16),
            _buildLabel("Description"),
            _buildRoundedTextField(_descriptionController, maxLines: 4),

            SizedBox(height: 16),
            _buildLabel("Date"),
            Row(
              children: [
                Expanded(
                  child: _buildRoundedTextField(_dateController),
                ),
                IconButton(
                  icon: Icon(Icons.calendar_today),
                  onPressed: _pickDate,
                )
              ],
            ),

            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("Start Time"),
                      Row(
                        children: [
                          Expanded(child: _buildRoundedTextField(_startTimeController)),
                          IconButton(
                            icon: Icon(Icons.access_time),
                            onPressed: () => _pickTime(isStart: true),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel("End Time"),
                      Row(
                        children: [
                          Expanded(child: _buildRoundedTextField(_endTimeController)),
                          IconButton(
                            icon: Icon(Icons.access_time),
                            onPressed: () => _pickTime(isStart: false),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6.0),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    );
  }

  // Widget _buildRoundedTextField(TextEditingController controller, {int maxLines = 1}) {
  //   return TextFormField(
  //     controller: controller,
  //     maxLines: maxLines,
  //     readOnly: false,  // Editable now
  //     decoration: InputDecoration(
  //       filled: true,
  //       fillColor: Colors.white,//Colors.grey[100],
  //       contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
  //       border: OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(16),
  //         borderSide: BorderSide.none,
  //       ),
  //     ),
  //   );
  // }
  Widget _buildRoundedTextField(
  TextEditingController controller, {
  int maxLines = 1,
  String? initialText,
}) {
  // Set the initial text only if the controller is empty
  if (initialText != null && controller.text.isEmpty) {
    controller.text = initialText;
  }

  return TextFormField(
    controller: controller,
    maxLines: maxLines,
    readOnly: false,
    decoration: InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

}
