import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/calendar/calendar.dart';
import 'package:prospectra/screens/menu/checkin-out/dialog1.dart';
import 'package:prospectra/screens/menu/timer/floatTimer.dart';
import 'package:flutter_svg/flutter_svg.dart'; // For custom radial bar (optional)
import 'package:carousel_slider/carousel_slider.dart';
import 'package:animated_digit/animated_digit.dart';
import 'package:animated_flip_counter/animated_flip_counter.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart' as Gauge;
import '../menu/checkin-out/checkin.dart';




class TestDashboardPage extends StatefulWidget {
const TestDashboardPage({super.key});

  @override
  _TestDashboardPageState createState() => _TestDashboardPageState();
}

class _TestDashboardPageState extends State<TestDashboardPage> with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin  {
  @override
  bool get wantKeepAlive => true;
  late AnimationController _controller;
  late Animation<double> _animation1;
  late Animation<double> _animation2;
  late Animation<double> _animation3;
  late Animation<double> _animation4;
  late Animation<double> _animation5;
  late Animation<double> _animation6;
  late Animation<double> _animation7;
  late Animation<double> _animation8;
  late List<KPIData> _chartData;
  // late List<KPIData> _chartData2;
  // late List<KPIData> _chartData3;
  // late List<KPIData> _chartData4;
  // late List<KPIData> _chartData5;
 @override
  void initState() {
    super.initState();
    _chartData = getChartData();
    // _chartData2 = getChartData2();
    // _chartData3 = getChartData3();
    // _chartData4 = getChartData4();
   _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    _animation1 = Tween<double>(begin: 0.0, end: _chartData[0].value).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    )..addListener(() {
        setState(() {}); // Rebuild on animation progress
      });

      _animation2 = Tween<double>(begin: 0.0, end: _chartData[1].value).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    )..addListener(() {
        setState(() {}); // Rebuild on animation progress
      });

      _animation3 = Tween<double>(begin: 0.0, end: _chartData[2].value).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    )..addListener(() {
        setState(() {}); // Rebuild on animation progress
      });

      _animation4 = Tween<double>(begin: 0.0, end: _chartData[3].value).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    )..addListener(() {
        setState(() {}); // Rebuild on animation progress
      });

      _animation5 = Tween<double>(begin: 0.0, end: _chartData[4].value).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    )..addListener(() {
        setState(() {}); // Rebuild on animation progress
      });

    //   _animation6 = Tween<double>(begin: 0.0, end: _chartData[5].value).animate(
    //   CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    // )..addListener(() {
    //     setState(() {}); // Rebuild on animation progress
    //   });


    _controller.forward(); // Start animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

bool desactivate=false;


  @override
  Widget build(BuildContext context) {
final screenSize = MediaQuery.of(context).size;
List<Widget> valuesWidget = [];
valuesWidget.add(
   Padding(padding: EdgeInsets.all(16),
  child:
  Column(
            children:[Center(
              child: SizedBox(
                width: 150,
                height: 150,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
                      CircularProgressIndicator(
                        value: _animation1.value, // 96%
                        strokeWidth: 25,
                        backgroundColor: Colors.grey[200],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3FAE2A)),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    // Score text
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // const Text(
                        //   'Taux de conversion',
                        //   style: TextStyle(
                        //     fontSize: 12,
                        //     color: Colors.grey,
                        //   ),
                        // ),
                        // const Text(
                        //   'des clients',
                        //   style: TextStyle(
                        //     fontSize: 12,
                        //     color: Colors.grey,
                        //   ),
                        // ),
                        // const SizedBox(height: 5),
//                         AnimatedFlipCounter(
//   duration: Duration(milliseconds: 500),
//    value: _chartData[0].value*100,
//   textStyle : TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black//Color(0xFF3FAE2A),
//                           ),
// ),
//                         AnimatedDigitWidget(
//   value: _chartData[0].value*100,
//   textStyle : TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black//Color(0xFF3FAE2A),
//                           ),
// ),
                        Text(
                          _chartData[0].percentage,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black//Color(0xFF3FAE2A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 35),
            Center(
            child:LegendItem(color: Color(0xFF3FAE2A), label: _chartData[0].kpi),
            ),
            ],
  ),
),
);

valuesWidget.add(
  Padding(padding: EdgeInsets.all(16),
  child:Column(
            children:[Center(
              child: SizedBox(
                width: 150,
                height: 150,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
                      CircularProgressIndicator(
                        value: _animation2.value, // 96%
                        strokeWidth: 25,
                        backgroundColor: Colors.grey[200],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3FAE2A)),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    // Score text
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _chartData[1].percentage,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black//Color(0xFF3FAE2A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 35),
            Center(
            child:LegendItem(color: Color(0xFF3FAE2A), label: _chartData[1].kpi),
            ),
            ],
  ),
  ),
);


valuesWidget.add(
  Padding(padding: EdgeInsets.all(16),
  child:Column(
            children:[Center(
              child: SizedBox(
                width: 150,
                height: 150,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
                      CircularProgressIndicator(
                        value: _animation3.value, // 96%
                        strokeWidth: 25,
                        backgroundColor: Colors.grey[200],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3FAE2A)),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    // Score text
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _chartData[2].percentage,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black//Color(0xFF3FAE2A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 35),
            Center(
            child:LegendItem(color: Color(0xFF3FAE2A), label: _chartData[2].kpi),
            ),
            ],
  ),
  ),
);

valuesWidget.add(
  Padding(padding: EdgeInsets.all(16),
  child:Column(
            children:[Center(
              child: SizedBox(
                width: 150,
                height: 150,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
                      CircularProgressIndicator(
                        value: _animation4.value, // 96%
                        strokeWidth: 25,
                        backgroundColor: Colors.grey[200],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3FAE2A)),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    // Score text
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _chartData[3].percentage,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black//Color(0xFF3FAE2A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 35),
            Center(
            child:LegendItem(color: Color(0xFF3FAE2A), label: _chartData[3].kpi),
            ),
            ],
  ),
  ),
);

valuesWidget.add(
  Padding(padding: EdgeInsets.all(16),
  child:Column(
            children:[Center(
              child: SizedBox(
                width: 150,
                height: 150,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
                      CircularProgressIndicator(
                        value: _animation5.value, // 96%
                        strokeWidth: 25,
                        backgroundColor: Colors.grey[200],
                        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3FAE2A)),
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    // Score text
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _chartData[4].percentage,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.black//Color(0xFF3FAE2A),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 35),
            Center(
            child:LegendItem(color: Color(0xFF3FAE2A), label: _chartData[4].kpi),
            ),
            ],
  ),
  ),
);

// valuesWidget.add(
//   Padding(padding: EdgeInsets.all(16),
//   child:Column(
//             children:[Center(
//               child: SizedBox(
//                 width: 150,
//                 height: 150,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     // Background circle
//                     SizedBox(
//                       width: 150,
//                       height: 150,
//                       child: 
//                       CircularProgressIndicator(
//                         value: _animation6.value, // 96%
//                         strokeWidth: 25,
//                         backgroundColor: Colors.grey[200],
//                         valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF3FAE2A)),
//                         strokeCap: StrokeCap.round,
//                       ),
//                     ),
//                     // Score text
//                     Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           _chartData[5].percentage,
//                           style: TextStyle(
//                             fontSize: 24,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black//Color(0xFF3FAE2A),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             const SizedBox(height: 35),
//             Center(
//             child:LegendItem(color: Color(0xFF3FAE2A), label: _chartData[5].kpi),
//             ),
//             ],
//   ),
//   ),
// );


List<Widget> KPIs = [];
KPIs.add(
       Padding(padding: EdgeInsets.fromLTRB(13,13,13,0),
  child:Column(
            children:[Center(
              child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 20, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData[0].value*100,
        width: 20,  gradient: const SweepGradient(
                colors: <Color>[
                  Color(0xFF19dd31),
                  Color(0xFF00ad13),
                  Color(0xFF19dd31),
                ],
                stops: <double>[0.0, 0.5, 1.0],
              ),//color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: _chartData[0].value*100),
            duration: const Duration(seconds: 2),
            builder: (context, value, _) =>
            Text('${value.toInt()}%',
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
          ],
         ),
     
     ),
     const SizedBox(height: 15),
            Center(
            child:LegendItem(color: Color(0xFF19dd31), label: _chartData[0].kpi),
            ),
     ],
      ),
      
    ),
);

KPIs.add(
       Padding(padding: EdgeInsets.fromLTRB(13,13,13,0),
  child:Column(
            children:[Center(
              child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 20, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData[1].value*100,
        width: 20,  gradient: const SweepGradient(
                colors: <Color>[
                  Color(0xFF19dd31),
                  Color(0xFF00ad13),
                  Color(0xFF19dd31),
                ],
                stops: <double>[0.0, 0.5, 1.0],
              ),//color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: _chartData[1].value*100),
            duration: const Duration(seconds: 2),
            builder: (context, value, _) =>
            Text('${value.toInt()}%',
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    
          ],
         
     ),
     ),
     const SizedBox(height: 15),
            Center(
            child:LegendItem(color: Color(0xFF19dd31), label: _chartData[1].kpi),
            ),
     ],
      ),
      
    ),
);

KPIs.add(
       Padding(padding: EdgeInsets.fromLTRB(13,13,13,0),
  child:Column(
            children:[Center(
              child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 20, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData[2].value*100,
        width: 20,  gradient: const SweepGradient(
                colors: <Color>[
                  Color(0xFF19dd31),
                  Color(0xFF00ad13),
                  Color(0xFF19dd31),
                ],
                stops: <double>[0.0, 0.5, 1.0],
              ),//color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: _chartData[2].value*100),
            duration: const Duration(seconds: 2),
            builder: (context, value, _) =>
            Text('${value.toInt()}%',
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
   
          ],
         ),
     
     ),
     const SizedBox(height: 15),
            Center(
            child:LegendItem(color: Color(0xFF19dd31), label: _chartData[2].kpi),
            ),
     ],
      ),
      
    ),
);

KPIs.add(
       Padding(padding: EdgeInsets.fromLTRB(13,13,13,0),
  child:Column(
            children:[Center(
              child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 20, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData[3].value*100,
        width: 20,  gradient: const SweepGradient(
                colors: <Color>[
                  Color(0xFF19dd31),
                  Color(0xFF00ad13),
                  Color(0xFF19dd31),
                ],
                stops: <double>[0.0, 0.5, 1.0],
              ),//color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: _chartData[3].value*100),
            duration: const Duration(seconds: 2),
            builder: (context, value, _) =>
            Text('${value.toInt()}%',
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
   
          ],
         ),
     
     ),
     const SizedBox(height: 15),
            Center(
            child:LegendItem(color: Color(0xFF19dd31), label: _chartData[3].kpi),
            ),
     ],
      ),
      
    ),
);

KPIs.add(
       Padding(padding: EdgeInsets.fromLTRB(13,13,13,0),
  child:Column(
            children:[Center(
              child: 
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // Background circle
                    SizedBox(
                      width: 150,
                      height: 150,
                      child: 
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 20, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData[4].value*100,
        width: 20,  gradient: const SweepGradient(
                colors: <Color>[
                  Color(0xFF19dd31),
                  Color(0xFF00ad13),
                  Color(0xFF19dd31),
                ],
                stops: <double>[0.0, 0.5, 1.0],
              ),//color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: _chartData[4].value*100),
            duration: const Duration(seconds: 2),
            builder: (context, value, _) =>
            Text('${value.toInt()}%',
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
   
          ],
         ),
     
     ),
     const SizedBox(height: 15),
            Center(
            child:LegendItem(color: Color(0xFF19dd31), label: _chartData[4].kpi),
            ),
     ],
      ),
      
    ),
);

// KPIs.add(
//        Padding(padding: EdgeInsets.fromLTRB(13,13,13,0),
//   child:Column(
//             children:[Center(
//               // child: SizedBox(
//               //   width: 200,
//               //   height: 200,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     // Background circle
//                     // Image.asset("assets/images/nnnneon.png", width:190, height:190, fit: BoxFit.fill),
//                     SizedBox(
//                       width: 150,
//                       height: 150,
//                       child: 
//     Gauge.SfRadialGauge(
//       //  enableLoadingAnimation: true, animationDuration: 4500,
//       axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
//     startAngle: 270, endAngle: 630, showTicks: false,
//     showLabels: false,
//     axisLineStyle: Gauge.AxisLineStyle(thickness: 20, 
//                  ),
//     pointers: 
//     <Gauge.GaugePointer>[
//       Gauge.RangePointer(value: _chartData[5].value*100,
//         width: 20,  gradient: const SweepGradient(
//                 colors: <Color>[
//                   Color(0xFF19dd31),
//                   Color(0xFF00ad13),
//                   Color(0xFF19dd31),
//                 ],
//                 stops: <double>[0.0, 0.5, 1.0],
//               ),//color: Color(0xFF3FAE2A),
//         enableAnimation: true,
//         cornerStyle: Gauge.CornerStyle.bothCurve
//         )
//        // Glow layer (blurry, lower opacity, slightly larger)
//         // Gauge.RangePointer(
//         //   value: _chartData[5].value*100,
//         //   width: 20,
//         //   sizeUnit: Gauge.GaugeSizeUnit.factor,
//         //   cornerStyle: Gauge.CornerStyle.bothCurve,
//         //   color: Colors.greenAccent.withOpacity(0.3),
//         //   enableAnimation: true,
//         //   animationDuration: 1200,
//         // ),

//         // // Main pointer (sharp)
//         // Gauge.RangePointer(
//         //   value: _chartData[5].value*100,
//         //   width: 15,
//         //   sizeUnit: Gauge.GaugeSizeUnit.factor,
//         //   cornerStyle: Gauge.CornerStyle.bothCurve,
//         //   gradient: SweepGradient(
//         //     colors: [
//         //       Color(0xFF00C853), // vivid green
//         //       Color(0xFF69F0AE), // greenAccent
//         //     ],
//         //   ),
//         //   enableAnimation: true,
//         //   animationDuration: 1200,
//         // ),
      
//         ],
//     annotations: <Gauge.GaugeAnnotation>[
//       Gauge.GaugeAnnotation(
//         // enableAnimation: true,
//         axisValue: 0.5,
//         verticalAlignment:Gauge.GaugeAlignment.center,
//         horizontalAlignment: Gauge.GaugeAlignment.center,
//         widget: Center(
//           child: TweenAnimationBuilder<double>(
//             tween: Tween<double>(begin: 0, end: _chartData[5].value*100),
//             duration: const Duration(seconds: 2),
//             builder: (context, value, _) =>
//             Text('${value.toInt()}%',
//               style: TextStyle(
//                   color: Color.fromARGB(255, 83, 81, 81),
//                     fontSize: 20.0,
//                     fontWeight: FontWeight.bold)) ,),
//       ) , angle: 270, 
//       positionFactor: 0.0,
//       )]
//     //  pointers: <Gauge.GaugePointer>[Gauge.NeedlePointer(value:_chartData[5].value*100, )],
//     //         annotations: <Gauge.GaugeAnnotation>[
//     //           Gauge.GaugeAnnotation(widget: Container(child:
//     //           Text(_chartData[5].percentage,style: TextStyle(fontSize: 25,fontWeight:FontWeight.bold))),
//     //               angle: 90,positionFactor: 0.5)]
        
//     )]),
//             ),
//           ],
//         //  ),
//      ),
//      ),
//      const SizedBox(height: 15),
//             Center(
//             child:LegendItem(color: Color(0xFF19dd31), label: _chartData[5].kpi),
//             ),
//      ],
//       ),
      
//     ),
// );





    return 
    SingleChildScrollView(
    child:
    Container(
      color: Color(0xFFF8F9FB),//Colors.white,
      // appBar: AppBar(
      //   title: const Text('Bonne'),
      //   centerTitle: true,
      //   elevation: 0,
      //   backgroundColor: Colors.white,
      //   foregroundColor: Colors.black,
      // ),
      // body:  Padding(
        padding: const EdgeInsets.fromLTRB(16,30.0,16,16),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header section with radial progress
//             Text(
//               textAlign: TextAlign.left,
//   'Overview',
//   style: TextStyle(
//     fontSize: 24,
//     fontWeight: FontWeight.bold,
//     color: Colors.black87,
//   ),
// ),

Flexible(
child:CarouselSlider(
        options: CarouselOptions(
            height: 245,//screenSize.height*0.35,
            // autoPlayAnimationDuration : Duration(seconds: 2),
            viewportFraction: 1,
            autoPlay: true,
            // aspectRatio: 3,
            enlargeCenterPage: true,
          ),
          items: KPIs
            
      ),
),
            // Text(
            //               _chartData1[0].kpi,
            //               style: const TextStyle(
            //                 fontSize: 14,
            //                 color: Colors.grey,
            //               ),
            //             ),
            // const SizedBox(height: 24),
            // const Divider(height: 1),
            // const SizedBox(height: 24),
            
            // Optimization cards
            // const Text(
            //   'Optimisations recommandées',
            //   style: TextStyle(
            //     fontSize: 18,
            //     fontWeight: FontWeight.bold,
            //   ),
            // ),
            // const SizedBox(height: 16),
          //   Padding(
          //     padding: EdgeInsets.symmetric(vertical: 30),
          // child:
          Card(
             color: Colors.white,//Colors.grey[100],
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
            child:Column(
              children: [
                 _buildOptimizationCard(
                  icon: Icon(Icons.input_outlined, color: Colors.white,),
                  clr: Colors.blue,
              title: 'Check-in / Check-out',
              description: 'N\'oubliez pas vos objectifs d\'aujourd\'hui.',
              onPressed: () {
      //           Navigator.push(
      // context,
      // MaterialPageRoute(
      //   builder: (context) => CheckInPage(),
      // ),
    // );
    if (FloatingTimerController().isRunning) {
      showCheckInDialog(context, true);
    }
    else
    {
      showCheckInDialog(context, false);
    }
    
              },
            ),
            const SizedBox(height: 8),
            const Divider(height: 1, color: Color.fromRGBO(238, 238, 238, 1),),
            const SizedBox(height: 8),
            _buildOptimizationCard(
              icon: Icon(Icons.calendar_month_outlined, color: Colors.white,),
              clr: Colors.green,
              title: 'Prise de Rendez-Vous',
              description: 'Planifiez vos visites pour une meilleure expérience.',
              onPressed: () async {
               
              showDialog(
      context: context,
      barrierDismissible: true, // prevent closing while loading
     builder: (context) => const Center(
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

   try {
      // Simulate loading or fetch your actual data here
      await Future.delayed(const Duration(seconds: 1)); // Keep it short for snappier feel
    } finally {
      // Ensure the loading dialog closes
      Navigator.of(context, rootNavigator: true).pop();
    }

    // Use pushReplacement if you don't want to return back, or push if you do
   Navigator.of(context).push(PageRouteBuilder(
  pageBuilder: (_, __, ___) => CalendarHomePage(),
  transitionsBuilder: (_, animation, __, child) {
    return FadeTransition(opacity: animation, child: child);
  },
));
                }
            ),
           const SizedBox(height: 8),
            const Divider(height: 1, color: Color.fromRGBO(238, 238, 238, 1),),
            const SizedBox(height: 8),
            _buildOptimizationCard(
              icon: Icon(Icons.edit_document, color: Colors.white,),
              clr: Colors.orangeAccent,
              title: 'Opérations de vente',
              description: 'Créeez vos propres documents de vente.',
              onPressed: () {
                
              },
            ),
              ],
            ),
          // ),

            ),
            // _buildOptimizationCard(
            //   title: 'Nettoyage du stockage',
            //   description: 'Supprimez les fichiers indésirables pour libérer de l\'espace.',
            // ),
            // const SizedBox(height: 16),
            
            // _buildOptimizationCard(
            //   title: 'Amélioration du système',
            //   description: 'Fermez les applis en arrière-plan pour permettre à votre appareil de fonctionner plus rapidement.',
            // ),
            // const SizedBox(height: 16),
            
            // _buildOptimizationCard(
            //   title: 'Virus et risques',
            //   description: 'Détectez et supprimez les virus pour protéger votre appareil.',
            // ),
            
            // const Spacer(),
            
            // Done button
        //     SizedBox(
        //       width: double.infinity,
        //       child: ElevatedButton(
        //         onPressed: () {},
        //         style: ElevatedButton.styleFrom(
        //           backgroundColor: Color(0xFF3FAE2A),
        //           foregroundColor: Colors.white,
        //           shape: RoundedRectangleBorder(
        //             borderRadius: BorderRadius.circular(8),
                  
        //         ),
        //         padding: const EdgeInsets.symmetric(vertical: 16),
                
        //       ),
        //       child: const Text(
        //           'Terminé',
        //           style: TextStyle(fontSize: 16),
        //         ),
        //     ),
        //   // ],
        // ),
          ],
        ),
      ),
    // ),
    );
  }

  Widget _buildOptimizationCard({
    required Icon icon,
    required Color clr,
    required String title,
    required String description,
    required VoidCallback onPressed,
  }) {
    return Container(
      color: Colors.white,//Colors.grey[100],
      margin: EdgeInsets.all(2),
      // elevation: 2,
      // shape: RoundedRectangleBorder(
      //   borderRadius: BorderRadius.circular(8),
      // ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(15.0,15,10,15),
        child: Row(
          children: [
           Container(
  padding: EdgeInsets.all(12),
  decoration: BoxDecoration(
    color: clr,
    shape: BoxShape.circle,
  ),
  child: icon,
),
SizedBox(width: 20,),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: onPressed,
              child: const Text(
                'Go',
                style: TextStyle(
                  color: Color(0xFF3FAE2A),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

List<KPIData> getChartData() {

    final List<KPIData> chartData = [
      // KPIData('Taux de conversion des clients', 11600, (11600/40000), "${((11600/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      // KPIData('Nombre de leads générés', 19490,(19490/40000),"${((19490/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      KPIData('Nombre de RDV réalisés vs planifiés', 29000,(29000/40000),"${((29000/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      KPIData('Chiffre d’affaires généré (par commercial)', 25600, (25600/40000), "${((25600/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      // KPIData('Cycle de vente moyen', 32900, (32900/40000), "${((32900/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      KPIData('SIM (Cartes SIM vendues ou activées)', 10490, (10490/40000), "${((10490/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      KPIData('Nombre des visites prospection réalisées ', 11600, (11600/40000), "${((11600/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      KPIData('Nombre de contrats signés', 19490,(19490/40000),"${((19490/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),

    ];
    return chartData;
  }
  // List<KPIData> getChartData2() {
  //   final List<KPIData> chartData = [
  //     KPIData('Chiffre d’affaires généré (par commercial)', 25600, (25600/40000), ((25600/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')+"%"),
  //     KPIData('Chiffre d’affaires généré (par produit)', 9490, (9490/40000), ((9490/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')+"%"),
  //     KPIData('Chiffre d’affaires généré (par région)', 14000, (14000/40000),((14000/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')+"%"),
  //   ];
  //   return chartData;
  // }
  // List<KPIData> getChartData3() {
  //   final List<KPIData> chartData = [
  //     KPIData('Cycle de vente moyen', 32900, (32900/40000), ((32900/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')+"%"),
  //     KPIData('SIM (Cartes SIM vendues ou activées)', 10490, (10490/40000), ((10490/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')+"%"),
  //   ];
  //   return chartData;
  // }
  // List<KPIData> getChartData4() {
  //   final List<KPIData> chartData = [
  //     KPIData('Chiffre d’affaires généré', 25600, (25600/40000), ((25600/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')+"%"),
  //     KPIData('Nombre de prospection', 14500, (14500/40000), ((14500/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')+"%"),
  //     KPIData('Nombre de contrat signé', 35790, (35790/40000), ((35790/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')+"%"),
  //   ];
  //   return chartData;
  // }
}

class KPIData {
  KPIData(this.kpi, this.nbr, this.value, this.percentage);
  final String kpi;
  final int nbr;
  final double value;
  final String percentage;
}
  



class LegendItem extends StatelessWidget {
  final Color color;
  final String label;

  const LegendItem({super.key, required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return 
    Center(
    // child:Padding(
    //   padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 50,
            height: 10,
            // color: Color(0xFF19dd31),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8), // Rounded corners for the box
              border: Border.all(
                color: Color(0xFF19dd31),//Color(0xFF3FAE2A), // Border color around the dot
                width: 2, // Border width
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
      child:
          Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400), ),
          ),
        ],
      ),
    // ),
    );
  }
}