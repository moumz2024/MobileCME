import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

void showAvancementDialog(BuildContext context)  {
  final List<AvancementData> data = [
    AvancementData('Complété', 40, Colors.green),
    // AvancementData('En cours', 35, Colors.blue),
    AvancementData('Non démarré', 60, Colors.grey.shade400),
  ];
//   showDialog(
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
//       await Future.delayed(const Duration(milliseconds: 300)); // Keep it short for snappier feel
//     } finally {
//       // Ensure the loading dialog closes
//       Navigator.of(context, rootNavigator: true).pop();
//     }
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: const Text('Avancement Check-in'),
      shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
   backgroundColor: Colors.white,
      content: SizedBox(
        width: 300,
        height: 300,
        child: SfCircularChart(
          legend: Legend(isVisible: true, overflowMode: LegendItemOverflowMode.wrap),
          series: <PieSeries<AvancementData, String>>[
            PieSeries<AvancementData, String>(
              dataSource: data,
              xValueMapper: (AvancementData d, _) => d.category,
              yValueMapper: (AvancementData d, _) => d.percentage,
              pointColorMapper: (AvancementData d, _) => d.color,
              dataLabelMapper: (AvancementData d, _) => '${d.percentage}%',
              dataLabelSettings: const DataLabelSettings(isVisible: true, textStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Fermer', style: TextStyle(color: Colors.green),),
        ),
      ],
    ),
  );
}

class AvancementData {
  final String category;
  final double percentage;
  final Color color;

  AvancementData(this.category, this.percentage, this.color);
}
