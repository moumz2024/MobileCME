import 'package:flutter/material.dart';

// import 'package:material_floating_search_bar_2/material_floating_search_bar_2.dart';

import 'package:syncfusion_flutter_charts/charts.dart';

import 'package:card_slider/card_slider.dart';
// import 'package:slide_to_act/slide_to_act.dart';

import 'package:carousel_slider/carousel_slider.dart';

import 'package:auto_size_text/auto_size_text.dart';

import 'package:sizer/sizer.dart';
import 'package:slimy_card_plus/slimy_card.dart';

import 'package:syncfusion_flutter_gauges/gauges.dart' as Gauge;

import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'package:carousel_slider/carousel_slider.dart';

import 'package:fluentui_system_icons/fluentui_system_icons.dart';

import 'package:url_launcher/url_launcher.dart';



final List<String> imageUrls = [
    'assets/images/slide13.jpeg',
    'assets/images/slide5.jpeg',
    'assets/images/slide1.jpeg',
    'assets/images/slide2.jpeg',
    'assets/images/slide3.jpeg',
    'assets/images/slide4.jpeg',
    'assets/images/slide6.jpeg',
    'assets/images/slide7.jpeg',
    'assets/images/slide8.jpeg',
    'assets/images/slide9.jpeg',
    'assets/images/slide10.jpeg',
    'assets/images/slide11.jpeg',
    'assets/images/slide12.jpeg',
    'assets/images/slide14.jpeg',
    'assets/images/slide15.jpeg',
    'assets/images/slide16.jpeg',
    'assets/images/slide17.jpeg',
  ];


final List<Service> services = [
  Service(image: Image.asset("assets/images/gift1.png", width: 32,), label: 'Offre 1'),
  Service(image: Image.asset("assets/images/gift2.png", width: 32,), label: 'Offre 2'),
  Service(image: Image.asset("assets/images/gift3.png", width: 32,), label: 'Offre 3'),
  Service(image: Image.asset("assets/images/gift4.png", width: 32,), label: 'Offre 4'),
  // Service(image: Image.asset("assets/images/gift5.png", width: 32,), label: 'Offre 5'),
  Service(image: Image.asset("assets/images/gift6.png", width: 32,), label: 'Offre 6'),
  Service(image: Image.asset("assets/images/gift7.png", width: 32,), label: 'Offre 7'),
  // Add more...
];

class Service {
  final Image image;
  final String label;
  Service({required this.image, required this.label});
}


class DashboardPage extends StatefulWidget {
const DashboardPage({super.key});

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with AutomaticKeepAliveClientMixin  {
  @override
  bool get wantKeepAlive => true;
  late List<GDPData> _chartData1;
  late List<GDPData> _chartData2;
  late List<GDPData> _chartData3;
  late List<GDPData> _chartData4;
  late List<GDPData> _chartData5;

  late TooltipBehavior _tooltipBehavior;
  
int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();


  @override
  void initState() {
    _chartData1 = getChartData1();
    _chartData2 = getChartData2();
    _chartData3 = getChartData3();
    _chartData4 = getChartData4();
    _chartData5 = getChartData5();
    _tooltipBehavior = TooltipBehavior(enable: true, textStyle: TextStyle(fontSize: 11), //tooltipPosition: TooltipPosition.pointer
    // builder: (dynamic data, dynamic point, dynamic series,
    //             int pointIndex, int seriesIndex) {
    //               return SizedBox(
    //                 child: AutoSizeText(
    //                   '${data.continent.toString()} : ${data.gpd.toString()}'
    //                 )
    //               );
    //             }
                );
    super.initState();
  }



Widget _getGauge({bool isRadialGauge = true}) {
    if (isRadialGauge) {
      return _getRadialGauge();
    } else {
      return _getLinearGauge();
    }
  }

  Widget _getRadialGauge() {
    return Gauge.SfRadialGauge(
        title: Gauge.GaugeTitle(
            text: 'Speedometer',
            textStyle:
                const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold)),
        axes: <Gauge.RadialAxis>[
          Gauge.RadialAxis(minimum: 0, maximum: 150, ranges: <Gauge.GaugeRange>[
            Gauge.GaugeRange(
                startValue: 0,
                endValue: 50,
                color: Colors.green,
                startWidth: 10,
                endWidth: 10),
            Gauge.GaugeRange(
                startValue: 50,
                endValue: 100,
                color: Colors.orange,
                startWidth: 10,
                endWidth: 10),
            Gauge.GaugeRange(
                startValue: 100,
                endValue: 150,
                color: Colors.red,
                startWidth: 10,
                endWidth: 10)
          ], pointers: <Gauge.GaugePointer>[
            Gauge.NeedlePointer(value: 90)
          ], annotations: <Gauge.GaugeAnnotation>[
            Gauge.GaugeAnnotation(
                widget: Container(
                    child: const Text('90.0',
                        style: TextStyle(
                            fontSize: 25, fontWeight: FontWeight.bold))),
                angle: 90,
                positionFactor: 0.5)
          ])
        ]);
  }

  Widget _getLinearGauge() {
    return Container(
      margin: EdgeInsets.all(10),
      child: Gauge.SfRadialGauge(
        axes: <Gauge.RadialAxis>[Gauge.RadialAxis(minimum: -60, maximum: 60,
        pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: 40, width: 0.1, sizeUnit: Gauge.GaugeSizeUnit.factor,
                gradient: const SweepGradient(
                    colors: <Color>[Color(0xFFCC2B5E), Color(0xFF753A88)],
                    stops: <double>[0.25, 0.75]
                ),), 
                   Gauge.MarkerPointer(value: 70),
                  Gauge.NeedlePointer(value: 60)],
                  annotations: <Gauge.GaugeAnnotation>[
              Gauge.GaugeAnnotation(axisValue: 50, positionFactor: 0.4,
              widget: Text('50.0', style:
              TextStyle(fontWeight: FontWeight.bold, fontSize: 20),))]
       )
      ],
          // minimum: 0.0,
          // maximum: 100.0,
          // orientation: LinearGaugeOrientation.horizontal,
          // majorTickStyle: LinearTickStyle(length: 20),
          // axisLabelStyle: TextStyle(fontSize: 12.0, color: Colors.black),
          // axisTrackStyle: LinearAxisTrackStyle(
          //     color: Colors.cyan,
          //     edgeStyle: LinearEdgeStyle.bothFlat,
          //     thickness: 15.0,
          //     borderColor: Colors.grey)
              ),
    );
  }


int activeIndex = 0;
  final CarouselSliderController controller = CarouselSliderController();

final List<Widget> imageSliders = imageUrls
    .map((item) => Container(
          child: Container(
            // margin: EdgeInsets.all(2.0),
            margin: const EdgeInsets.symmetric(horizontal: 0), // 👈 fine-tune spacing
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
             boxShadow: [
      BoxShadow(
 color: Color(0x00000000).withOpacity(0.5),
 offset: Offset(0, 3),
 blurRadius: 10,
 spreadRadius: -15,
)
      
    ],
          ),
           child:Padding(
      padding: const EdgeInsets.only(bottom: 16), // 👈 space for shadow
            child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(5.0)),
                child: Stack(
                  children: <Widget>[
                    Image.asset(item, fit: BoxFit.fill,  width: double.infinity, height: double.infinity,),
                    Positioned(
                      bottom: 0.0,
                      left: 0.0,
                      right: 0.0,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.fromARGB(200, 0, 0, 0),
                              Color.fromARGB(0, 0, 0, 0)
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                            vertical: 10.0, horizontal: 20.0),
                        // child: Text(
                        //   'No. ${imageUrls.indexOf(item)} image',
                        //   style: TextStyle(
                        //     color: Colors.white,
                        //     fontSize: 20.0,
                        //     fontWeight: FontWeight.bold,
                        //   ),
                        // ),
                      ),
                    ),
                  ],
                )),
          ),),
        ))
    .toList();




Future<void> _openPdf() async {
    final uri = Uri.parse("https://mobilis.dz/storage/2655/Avis-de-lancement.pdf");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch';
    }
  }





  @override
Widget build(BuildContext context) {
  final screenSize = MediaQuery.of(context).size;
    final isMobile = screenSize.width <= 640;
    final x = screenSize.width*0.5;
    final y = screenSize.height*2;




List<Widget> KPIs = [];
KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData1[0].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData1[0].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData1[0].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData1[1].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData1[1].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData1[1].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData1[2].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData1[2].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData1[2].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData2[0].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData2[0].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData2[0].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData2[1].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData2[1].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData2[1].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData2[2].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData2[2].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData2[2].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData3[0].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData3[0].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData3[0].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData3[1].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData3[1].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData3[1].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);


KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData4[0].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData4[0].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData4[0].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData4[1].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData4[1].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData4[1].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);

KPIs.add(
      Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
    shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),),
child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
      Center(
     child:SizedBox(
               height: screenSize.height*0.15, 
         child: Row(     
          children: [
            Container(
              width: screenSize.width*0.3,
              margin: EdgeInsets.all(15),
    child:
    Gauge.SfRadialGauge(
      axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
    startAngle: 270, endAngle: 630, showTicks: false,
    showLabels: false,
    axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
                 ),
    pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData4[2].value*100,
        width: 10,  color: Color(0xFF3FAE2A),
        enableAnimation: true,
        cornerStyle: Gauge.CornerStyle.bothCurve
        )],
    annotations: <Gauge.GaugeAnnotation>[
      Gauge.GaugeAnnotation(
        axisValue: 0.5,
        verticalAlignment:Gauge.GaugeAlignment.center,
        horizontalAlignment: Gauge.GaugeAlignment.center,
        widget: Center(
          child: Container(
            child:Text(_chartData4[2].percentage,
              style: TextStyle(
                  color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold)) ,),
      ) , angle: 270, 
      positionFactor: 0.0,
      )]
    )]),
            ),
    Flexible(
      flex:1,
      child:Padding(
        padding: EdgeInsets.all(15),
      child: Text(
        _chartData4[2].continent,
        style: TextStyle(
          color: Color.fromARGB(255, 83, 81, 81),
                    fontSize: 14.0,
        ),
      ),
      ),
    )
          ],
         ),
     ),
     ),
     ],
      ),
      
    ),
);





List<Widget> valuesWidget = [];
valuesWidget.add(Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
      shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),
  ),
      child:Center(
     child:Column(
        children: [
          Expanded(
              // height of the Container widget
              // height: screenSize.height*0.4, 
              // width of the Container widget
              // width: screenSize.width*0.9,  
    child:SfCircularChart(
      palette: <Color>[Colors.amber, const Color.fromARGB(255, 227, 56, 213), Colors.blueAccent],
       margin: EdgeInsets.fromLTRB(0,25,0,25),
      title:
          ChartTitle(text: 'Indicateurs de Performance \n (KPIs)', textStyle: TextStyle(fontSize: 12)),
      legend:
          Legend(isVisible: true,  overflowMode: LegendItemOverflowMode.wrap,  position: LegendPosition.bottom,  iconHeight:20,  orientation: LegendItemOrientation.horizontal, shouldAlwaysShowScrollbar:true, //textStyle: TextStyle(fontSize: 11, overflow: TextOverflow.ellipsis,), //isResponsive: true,//offset: Offset(x, y) //alignment: ChartAlignment.far//isResponsive: true //offset: Offset(20, 40)
          ),
      tooltipBehavior: _tooltipBehavior,
      series: <CircularSeries>[
        RadialBarSeries<GDPData, String>(
            radius: "70%",
            dataSource: _chartData1,
            xValueMapper: (GDPData data, _) => data.continent,
            yValueMapper: (GDPData data, _) => data.gdp,
            dataLabelMapper: (GDPData data, _) => data.percentage,
            dataLabelSettings: DataLabelSettings(isVisible: true,               


),
            enableTooltip: true,
            // strokeWidth: 0.5,
            maximumValue: 40000)
      ],
    )
     ),
        ],
     ),
      ),
    ),
    );


// valuesWidget.add(Card(
//       margin: EdgeInsets.all(15),
//       color: Colors.white,
//       elevation:0.5,
//       shape: RoundedRectangleBorder(
//     side: BorderSide(color: Colors.grey.shade300, width: 0.3),
//     borderRadius: BorderRadius.circular(20),
//   ),
//       child:Center(
//      child:Container(
//               // height of the Container widget
//               // height: screenSize.height*0.4, 
//               // width of the Container widget
//               // width: screenSize.width*0.9,  
//     child:SfCircularChart(
//       palette: <Color>[ Colors.green, Colors.redAccent, const Color.fromARGB(255, 101, 15, 239)],
//        margin: EdgeInsets.fromLTRB(0,25,0,25),
//       title:
//           ChartTitle(text: 'Indicateurs de Performance \n (KPIs)', textStyle: TextStyle(fontSize: 12)),
//       legend:
//           Legend(isVisible: true,  overflowMode: LegendItemOverflowMode.wrap,  position: LegendPosition.bottom,  iconHeight:20, isResponsive: true, orientation: LegendItemOrientation.horizontal, shouldAlwaysShowScrollbar:true //textStyle: TextStyle(fontSize: 9.5, overflow: TextOverflow.ellipsis,),//offset: Offset(x, y) //alignment: ChartAlignment.far//isResponsive: true //offset: Offset(20, 40)
//           ),
//       tooltipBehavior: _tooltipBehavior,
//       series: <CircularSeries>[
//         RadialBarSeries<GDPData, String>(
//             radius: "80%",
//             dataSource: _chartData2,
//             xValueMapper: (GDPData data, _) => data.continent,
//             yValueMapper: (GDPData data, _) => data.gdp,
//             dataLabelSettings: DataLabelSettings(isVisible: false),
//             enableTooltip: true,
//             // strokeWidth: 0.5,
//             maximumValue: 40000)
//       ],
//     )
//      ),
//      ),
//     ),
//     );


valuesWidget.add(Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
      shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),
  ),
      child:Center(
     child:Container(
              // height of the Container widget
              // height: screenSize.height*0.4, 
              // width of the Container widget
              // width: screenSize.width*0.9,  
    child:SfCircularChart(
      palette: <Color>[const Color.fromARGB(255, 255, 139, 7), const Color.fromARGB(255, 244, 98, 183), const Color.fromARGB(255, 80, 209, 221),],
       margin: EdgeInsets.fromLTRB(0,25,0,25),
      title:
          ChartTitle(text: 'Indicateurs de Performance \n (KPIs)', textStyle: TextStyle(fontSize: 12)),
      legend:
          Legend(isVisible: true,  overflowMode: LegendItemOverflowMode.wrap,  position: LegendPosition.bottom,  iconHeight:20, isResponsive: true, orientation: LegendItemOrientation.horizontal, shouldAlwaysShowScrollbar:true //textStyle: TextStyle(fontSize: 9.5, overflow: TextOverflow.ellipsis,),//offset: Offset(x, y) //alignment: ChartAlignment.far//isResponsive: true //offset: Offset(20, 40)
          ),
      tooltipBehavior: _tooltipBehavior,
      series: <CircularSeries>[
        RadialBarSeries<GDPData, String>(
            radius: "70%",
            dataSource: _chartData3,
            xValueMapper: (GDPData data, _) => data.continent,
            yValueMapper: (GDPData data, _) => data.gdp,
            dataLabelMapper: (GDPData data, _) => data.percentage,
            dataLabelSettings: DataLabelSettings(isVisible: true),
            enableTooltip: true,
            // strokeWidth: 0.5,
            maximumValue: 40000)
      ],
    )
     ),
     ),
    ),
    );


valuesWidget.add(Card(
      margin: EdgeInsets.fromLTRB(10,0,10,10),
      color: Color(0xFFfbfcff),
      elevation:0.5,
      shape: RoundedRectangleBorder(
    side: BorderSide(color: Colors.grey.shade300, width: 0.3),
    borderRadius: BorderRadius.circular(10),
  ),
      child:Center(
     child:Container(
              // height of the Container widget
              // height: screenSize.height*0.4, 
              // width of the Container widget
              // width: screenSize.width*0.9,  
    child:SfCircularChart(
      // palette: <Color>[Colors.amber, const Color.fromARGB(255, 227, 56, 213), Colors.green, Colors.redAccent, Colors.blueAccent, Colors.teal],
       margin: EdgeInsets.fromLTRB(0,25,0,25),
      title:
          ChartTitle(text: 'Indicateurs de Performance \n (KPIs)', textStyle: TextStyle(fontSize: 12)),
      legend:
          Legend(isVisible: true,  overflowMode: LegendItemOverflowMode.wrap,  position: LegendPosition.bottom,  iconHeight:20, isResponsive: true, orientation: LegendItemOrientation.horizontal, shouldAlwaysShowScrollbar:true //textStyle: TextStyle(fontSize: 9.5, overflow: TextOverflow.ellipsis,),//offset: Offset(x, y) //alignment: ChartAlignment.far//isResponsive: true //offset: Offset(20, 40)
          ),
      tooltipBehavior: _tooltipBehavior,
      series: <CircularSeries>[
        RadialBarSeries<GDPData, String>(
            radius: "70%",
            dataSource: _chartData4,
            xValueMapper: (GDPData data, _) => data.continent,
            yValueMapper: (GDPData data, _) => data.gdp,
            dataLabelMapper: (GDPData data, _) => data.percentage,
            dataLabelSettings: DataLabelSettings(isVisible: true),
            enableTooltip: true,
            // strokeWidth: 0.5,
            maximumValue: 40000)
      ],
    )
     ),
     ),
    ),
    );



  return SingleChildScrollView(
  child:Container(
    color: Color.fromARGB(255, 248, 249, 251),//Color(0xFFF7F7F7),
    height: screenSize.height,
    // This is handled by the search bar itself.
    //resizeToAvoidBottomInset: false,
    // body: 
    child:Column(
      mainAxisSize: MainAxisSize.min,
      children:[
        // buildFloatingSearchBar(),
    //   Stack(
    //   fit: StackFit.expand,
    //   children: [
    //     // buildMap(),
    //     // buildBottomNavigationBar(),
    //     buildFloatingSearchBar(context),
    //   ],
    // ),

// Center(
//      child: Gauge.SfRadialGauge(
//       axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
//     startAngle: 0, endAngle: 360, showTicks: false,
//     showLabels: false,
//     axisLineStyle: Gauge.AxisLineStyle(thickness: 20),
//     pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: 73,
//         width: 20, color: Color(0xFFFFCD60),
//         enableAnimation: true,
//         cornerStyle: Gauge.CornerStyle.bothCurve
//         )],
//     annotations: <Gauge.GaugeAnnotation>[
//       Gauge.GaugeAnnotation(widget: Column(children: <Widget>[Container(
//           width: 50.00 ,
//           height:  50.00,
//           decoration: new BoxDecoration(
//             image: new DecorationImage(
//               image: ExactAssetImage('images/sun.png'),
//               fit: BoxFit.fitHeight,
//             ),
//           )),
//         Padding(padding: EdgeInsets.fromLTRB(0, 2, 0, 0),
//           child: Container(child:Text('73°F',
//               style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 25)) ,),)
//       ],) , angle: 270, positionFactor: 0.1)]
//     )]),
// ),
    // Center(
    //   child:_getGauge(),
    // ),

//  Center(
//       widthFactor:screenSize.width-20,
//       child: Card(
//       margin: EdgeInsets.fromLTRB(10,10,10,10),
//       color: Color(0xFFfbfcff),
//       elevation:0.5,
//     shape: RoundedRectangleBorder(
//     side: BorderSide(color: Colors.grey.shade300, width: 0.3),
//     borderRadius: BorderRadius.circular(10),),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             // padding: const EdgeInsets.only(top: 22.0, bottom: 8.0),

//             children:[ 
//               Padding(
//                 padding: EdgeInsets.fromLTRB(25, 0, 5, 0),
//               child:Text("Accédez à votre historique d'activités",
//             textAlign: TextAlign.left,
//                 style: new TextStyle(
//                     color: Color.fromARGB(255, 0, 0, 0),
//                     fontSize: 14.0,
//                     // fontWeight: FontWeight.bold
//                     )),
//               ),
//                     IconButton(
//       icon: Icon(Icons.arrow_forward),
//       onPressed: () {
//         // Your action here
//       },
//     ),
//             ],
//           ),
//       ),
// ),


    Center(
      // heightFactor: screenSize.height*0.35,
      widthFactor:screenSize.width,
      child:Column(
        children: [
          SizedBox(height: 16),
          CarouselSlider(
            items: imageSliders,
            carouselController: _controller,
            options: CarouselOptions(
              // padEnds: false, // 👈 Removes padding at the start and end
              // viewportFraction: 0.95, // 👈 Makes each item take full width (no spacing)
    // enlargeCenterPage: false, // 👈 Prevents scaling that adds visual gaps
                height: 230, // Adjust based on your layout
    viewportFraction: 0.92, // 👈 slight gap + peeking effect
   enlargeCenterPage: true,
    enlargeFactor: 0.15, // 👈 subtle zoom (default is 0.3)
    enlargeStrategy: CenterPageEnlargeStrategy.scale, // 👈 smooth scale zoom
    // padEnds: false, // 👈 prevent extra space on edges
    autoPlay: true,
    autoPlayInterval: Duration(seconds: 4),
  //  padEnds: false, // 👈 removes extra padding on sides
                onPageChanged: (index, reason) {
                  setState(() {
                    _current = index;
                  });
                }),
          ),
        // Row(
        //   mainAxisAlignment: MainAxisAlignment.center,
        //   children: imageUrls.asMap().entries.map((entry) {
        //     return GestureDetector(
        //       onTap: () => _controller.animateToPage(entry.key),
        //       child: Container(
        //         width: 12.0,
        //         height: 12.0,
        //         margin: EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        //         decoration: BoxDecoration(
        //             shape: BoxShape.circle,
        //             color: (Theme.of(context).brightness == Brightness.dark
        //                     ? Colors.white
        //                     : Colors.black)
        //                 .withOpacity(_current == entry.key ? 0.9 : 0.4)),
        //       ),
        //     );
        //   }).toList(),
        // ),
          // CarouselSlider.builder(
          //   carouselController: controller,
          //   itemCount: widget.imageUrls.length,
          //   itemBuilder: (context, index, realIndex) {
          //     final url = widget.imageUrls[index];
          //     return buildImage(url);
          //   },
          //   options: CarouselOptions(
          //     height: 250,
          //     autoPlay: true,
          //     enlargeCenterPage: true,
          //     onPageChanged: (index, reason) => setState(() => activeIndex = index),
          //     viewportFraction: 0.9,
          //     autoPlayInterval: Duration(seconds: 4),
          //     autoPlayAnimationDuration: Duration(milliseconds: 800),
          //     autoPlayCurve: Curves.fastOutSlowIn,
          //   ),
          // ),
          SizedBox(height: 6),
          AnimatedSmoothIndicator(
            activeIndex: _current,
            count: imageUrls.length,
            effect: ExpandingDotsEffect(
              dotHeight: 8,
              dotWidth: 8,
              activeDotColor: Colors.redAccent,
              dotColor: Colors.grey.shade300,
            ),
          ),
        ],
      ),
    ),

// Center(
//       widthFactor:screenSize.width-20,
//       child: Card(
//       margin: EdgeInsets.fromLTRB(10,10,10,10),
//       color: Color(0xFFfbfcff),
//       elevation:0.5,
//     shape: RoundedRectangleBorder(
//     side: BorderSide(color: Colors.grey.shade300, width: 0.3),
//     borderRadius: BorderRadius.circular(10),),
//     child: Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             // padding: const EdgeInsets.only(top: 22.0, bottom: 8.0),

//             children:[ 
//               Padding(
//                 padding: EdgeInsets.fromLTRB(25, 0, 5, 0),
//               child:Text("Accédez à votre historique d'activités",
//             textAlign: TextAlign.left,
//                 style: new TextStyle(
//                     color: Color.fromARGB(255, 0, 0, 0),
//                     fontSize: 14.0,
//                     // fontWeight: FontWeight.bold
//                     )),
//               ),
//                     IconButton(
//       icon: Icon(Icons.arrow_forward),
//       onPressed: () {
//         // Your action here
//       },
//     ),
//             ],
//           ),
//       ),
// ),

SizedBox(height: 15,),

Center(
  child:Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  mainAxisSize: MainAxisSize.max,
  children: [
    Padding(
      padding: const EdgeInsets.only(left: 12.0),
      child: 
   Text(
        "Offres",
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Color(0xFF333645),
        ),
      ),
    ),
    // const SizedBox(height: 12),
    SizedBox(
  height: 150, // adjust height as needed
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.fromLTRB(16,10,16,16),
    itemCount: services.length,
    itemBuilder: (context, index) {
      final service = services[index];
      return Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Container(
          width: 100,
          decoration: BoxDecoration(
            color: Colors.white,//Color(0xFFfbfcff),
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                service.label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children:[
              Text(
                service.label,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.red),
                
              ),
              Icon(FluentIcons.gift_20_regular, size: 24, color: Colors.red),
                ],
              ),
              service.image,
              // Image.asset(service.image, width: 32,),
              // Icon(service.icon, size: 32, color: Colors.red),
              const SizedBox(height: 8),
              
            ],
          ),
        ),
      );
    },
  ),
)

  ],
),
),


SizedBox(height: 10,),

// Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 10,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Réduction",
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.black87,
//             ),
//           ),
//           const SizedBox(height: 12),
//           ElevatedButton.icon(
//             onPressed: _openPdf,
//             icon: const Icon(Icons.picture_as_pdf),
//             label: const Text("View PDF"),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.green,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//               padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             ),
//           ),
//         ],
//       ),
//     ),

// Center(
//   child:Column(
//   crossAxisAlignment: CrossAxisAlignment.start,
//   mainAxisSize: MainAxisSize.max,
//   children: [
//     Padding(
//       padding: const EdgeInsets.only(left: 12.0),
//       child: 
//    Text(
//         "Stock",
//         style: TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.bold,
//           color: Color(0xFF333645),
//         ),
//       ),
//     ),
//     // const SizedBox(height: 12),
//     SizedBox(
//   height: 150, // adjust height as needed
//   child: ListView.builder(
//     scrollDirection: Axis.horizontal,
//     padding: const EdgeInsets.all(16),
//     itemCount: services.length,
//     itemBuilder: (context, index) {
//       final service = services[index];
//       return Padding(
//         padding: const EdgeInsets.only(right: 12),
//         child: Container(
//           width: 100,
//           decoration: BoxDecoration(
//             color: Color(0xFFfbfcff),
//             borderRadius: BorderRadius.circular(4),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.1),
//                 blurRadius: 6,
//                 offset: Offset(0, 3),
//               ),
//             ],
//           ),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 service.label,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 14),
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children:[
//               Text(
//                 service.label,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(fontSize: 14, color: Colors.red),
                
//               ),
//               Icon(FluentIcons.gift_20_regular, size: 24, color: Colors.red),
//                 ],
//               ),
//               service.image,
//               // Image.asset(service.image, width: 32,),
//               // Icon(service.icon, size: 32, color: Colors.red),
//               const SizedBox(height: 8),
              
//             ],
//           ),
//         ),
//       );
//     },
//   ),
// )

//   ],
// ),
// ),


SizedBox(height: 10,),

//  Center(
      
//       child: Card(
//       margin: EdgeInsets.fromLTRB(10,0,10,10),
//       color: Color(0xFFfbfcff),
//       elevation:0.5,
//     shape: RoundedRectangleBorder(
//     side: BorderSide(color: Colors.grey.shade300, width: 0.3),
//     borderRadius: BorderRadius.circular(10),),
// child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: <Widget>[
//           Padding(
//             padding: EdgeInsets.fromLTRB(20,20,20,5),
//             child:Text(
//               "Commencez à fixer vos objectifs",
//               style: TextStyle(
//                 fontSize: 16,
//               ),
//               textAlign: TextAlign.center,
//             )
//             ),
//              Padding(
//             padding: EdgeInsets.fromLTRB(60,5,60,10),
//             child:Text(
//               "et gérez vos ventes efficacement",
//               style: TextStyle(
//                 fontSize: 12,
//               ),
//               textAlign: TextAlign.center,
//             )
//             ),
//           Padding(
//             padding: EdgeInsets.fromLTRB(40,20,40,20),
//            child:Row(   
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,  
//           children: [
// Container(
//   width: 70,
//   height: 70,
//   decoration: BoxDecoration(
//     color: Colors.yellow[700],
//     borderRadius: BorderRadius.circular(12),
    
//   ), // dark background helps glow pop
//   child: Center(
//     child: Stack(
//       alignment: Alignment.center,
//       children: [
//         Image.asset("assets/images/manager.png", height: 30,),
//       ],
//     ),
//   ),
// ),

// Container(
//   width: 70,
//   height: 70,
//   decoration: BoxDecoration(
//     color: const Color.fromARGB(255, 6, 181, 82),
//     borderRadius: BorderRadius.circular(12),
    
//   ), // dark background helps glow pop
//   child: Center(
//     child: Stack(
//       alignment: Alignment.center,
//       children: [
//         Image.asset("assets/images/task.png", height: 30,),
//       ],
//     ),
//   ),
// ),

// Container(
//   width: 70,
//   height: 70,
//   decoration: BoxDecoration(
//     color: const Color.fromARGB(255, 251, 45, 45),
//     borderRadius: BorderRadius.circular(12),
    
//   ), // dark background helps glow pop
//   child: Center(
//     child: Stack(
//       alignment: Alignment.center,
//       children: [
//         Image.asset("assets/images/perfection.png", height: 30,),
//       ],
//     ),
//   ),
// ),

//           ],
//           ),
//           ),
//           new Divider(
//             color: Colors.grey.shade300, thickness: 0.5,
//           ),
//       Center(
//      child:TextButton(
//   onPressed: () {
//     // Handle button press
//   },
//   style: TextButton.styleFrom(
//     foregroundColor: Color(0xFF3FAE2A), backgroundColor: Colors.transparent, // Text color
//   ),
//   child: Text('AJOUTER UNE TÂCHE'),
// )
//      ),
//      ],
//       ),
      
//     ),
//     ),





   
//      Center(
      
//       child: Card(
//       margin: EdgeInsets.fromLTRB(10,0,10,10),
//       color: Color(0xFFfbfcff),
//       elevation:0.5,
//     shape: RoundedRectangleBorder(
//     side: BorderSide(color: Colors.grey.shade300, width: 0.3),
//     borderRadius: BorderRadius.circular(10),),
// child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: <Widget>[
//           new Padding(
//             padding: const EdgeInsets.only(top: 22.0, bottom: 8.0),
//             child: new Text("Check-ins",
//             textAlign: TextAlign.left,
//                 style: new TextStyle(
//                     color: Color.fromARGB(255, 0, 0, 0),
//                     fontSize: 14.0,
//                     fontWeight: FontWeight.bold)),
//           ),
//           new Divider(
//             color: Colors.grey.shade300, thickness: 0.5,
//           ),
//       Center(
//      child:Container(
//               // height of the Container widget
//                height: screenSize.height*0.15, 
//               // width of the Container widget
//               // width: screenSize.width*0.9,  
//          child: Row(     
//           children: [
//             Container(
//               width: screenSize.width*0.3,
//               margin: EdgeInsets.all(15),
//     child:
//     Gauge.SfRadialGauge(
//       axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
//     startAngle: 0, endAngle: 360, showTicks: false,
//     showLabels: false,
//     axisLineStyle: Gauge.AxisLineStyle(thickness: 10),
//     pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: 50,
//         width: 10, color: Color(0xFFFFCD60),
//         enableAnimation: true,
//         cornerStyle: Gauge.CornerStyle.bothCurve
//         )],
//     annotations: <Gauge.GaugeAnnotation>[
//       Gauge.GaugeAnnotation(
//         // positionFactor: 0.5,
//         axisValue: 0.5,
//         verticalAlignment:Gauge.GaugeAlignment.center,
//         horizontalAlignment: Gauge.GaugeAlignment.center,
//         widget: Column(children: <Widget>[
//         SizedBox(height:20.0),
//         Padding(
//           padding: EdgeInsets.fromLTRB(0, 4, 0, 0),
//           child: Container(
//             // alignment: Alignment(screenSize.width/2, screenSize.height/2),
//             child:Text('50%',
//               style: TextStyle(
//                   color: Color.fromARGB(255, 83, 81, 81),
//                     fontSize: 9.0,)) ,),),
//                     Container(
//           width: 30.00 ,
//           height:  30.00,
//           decoration: new BoxDecoration(
//             image: new DecorationImage(
//               image: ExactAssetImage('assets/images/winner.png'),
//               fit: BoxFit.fitHeight,
//             ),
//           )),
        
//       ],) , angle: 270, positionFactor: 0.1
//       )]
//     )]),
//     // SfCircularChart(
//     //   palette: <Color>[ Colors.green, Colors.redAccent, const Color.fromARGB(255, 101, 15, 239)],
//     //    margin: EdgeInsets.all(10),
//     //   // title:
//     //   //     ChartTitle(text: 'Indicateurs de Performance \n (KPIs)', textStyle: TextStyle(fontSize: 12)),
//     //   centerX: "50%",
//     //   legend:
//     //       Legend(isVisible: false,  overflowMode: LegendItemOverflowMode.wrap,  position: LegendPosition.right,  iconHeight:0, //isResponsive: true, //orientation: LegendItemOrientation.horizontal, shouldAlwaysShowScrollbar:true //textStyle: TextStyle(fontSize: 9.5, overflow: TextOverflow.ellipsis,),//offset: Offset(x, y) //alignment: ChartAlignment.far//isResponsive: true //offset: Offset(20, 40)
//     //       ),
//     //   tooltipBehavior: _tooltipBehavior,
//     //   series: <CircularSeries>[
//     //     RadialBarSeries<GDPData, String>(
//     //         radius: "80%",
//     //         // innerRadius: '50%',
//     //                                         useSeriesColor: true,
//     //                             trackOpacity: 0.3,
//     //                             // cornerStyle: CornerStyle.bothCurve,

//     //         // legendIconType: LegendIconType.,
//     //         dataSource: _chartData5,
//     //         xValueMapper: (GDPData data, _) => data.continent,
//     //         yValueMapper: (GDPData data, _) => data.gdp,
//     //         // dataLabelMapper: (GDPData data, _) => data.percentage,
//     //         dataLabelSettings: DataLabelSettings(isVisible: false),
//     //         enableTooltip: false,
//     //         // strokeWidth: 0.5,
//     //         maximumValue: 40000)
//     //   ],
//     // ),
//             ),
//     Flexible(
//       flex:1,
//       child:Padding(
//         padding: EdgeInsets.all(15),
//       child: Text(
//         "Vous devez être à 1 check-in. Courage! Vous y êtes presque!",
//         style: TextStyle(
//           color: Color.fromARGB(255, 83, 81, 81),
//                     fontSize: 12.0,
//         ),
//       ),
//       ),
//     )
//           ],
//          ),
//      ),
//      ),
//      ],
//       ),
      
//     ),
//     ),


//  Center(child: SlimyCard(
//                 // In topCardWidget below, imagePath changes according to the
//                 // status of the SlimyCard(snapshot.data).
//                 width: screenSize.width-30,
//                 color: Color(0xFF3FAE2A),
//                 topCardWidget: topCardWidget(),
//                 bottomCardWidget: bottomCardWidget(),
//                 slimeEnabled: true,
//               ),
//               ),


//      Center(
//       child:Column(
//   crossAxisAlignment: CrossAxisAlignment.start,
//   mainAxisSize: MainAxisSize.max,
//   children: [
//     Padding(
//       padding: const EdgeInsets.only(left: 12.0),
//       child: 
//    Text(
//         "Objectifs",
//         style: TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.bold,
//           color: Color(0xFF333645),
//         ),
//       ),
//     ),
//     SizedBox(height: 10,),
//       Card(
//       margin: EdgeInsets.fromLTRB(10,0,10,10),
//       color: Color(0xFFfbfcff),
//       elevation:0.5,
//     shape: RoundedRectangleBorder(
//     side: BorderSide(color: Colors.grey.shade300, width: 0.3),
//     borderRadius: BorderRadius.circular(10),),
// child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: <Widget>[
//       Center(
//      child:Container(
//               // height of the Container widget
//                height: screenSize.height*0.15, 
//               // width of the Container widget
//               // width: screenSize.width*0.9,  
//          child: Row(     
//           children: [
//             Container(
//               width: screenSize.width*0.3,
//               margin: EdgeInsets.all(15),
//     child:
//     Gauge.SfRadialGauge(
//       axes: <Gauge.RadialAxis>[Gauge.RadialAxis(  interval: 10,
//     startAngle: 270, endAngle: 630, showTicks: false,
//     showLabels: false,
//     axisLineStyle: Gauge.AxisLineStyle(thickness: 10, 
//                  ),
//     pointers: <Gauge.GaugePointer>[Gauge.RangePointer(value: _chartData1[0].value*100,
//         width: 10,  color: Color(0xFF3FAE2A),
//         // gradient: const SweepGradient(
//         //               colors: <Color>[Color(0xFF3FAE2A), Color.fromARGB(255, 32, 113, 32)],
//         //               stops: <double>[0.25, 0.75]
//         //           ),
//         enableAnimation: true,
//         cornerStyle: Gauge.CornerStyle.bothCurve
//         )],
//     annotations: <Gauge.GaugeAnnotation>[
//       Gauge.GaugeAnnotation(
//         // positionFactor: 0.5,
//         axisValue: 0.5,
//         verticalAlignment:Gauge.GaugeAlignment.center,
//         horizontalAlignment: Gauge.GaugeAlignment.center,
//         widget: Center(
//           // children: <Widget>[
//         // SizedBox(height:20.0),
//         // Padding(
//           // padding: EdgeInsets.fromLTRB(0, 4, 0, 0),
//           child: Container(
//             // alignment: Alignment(screenSize.width/2, screenSize.height/2),
//             child:Text(_chartData1[0].percentage,
//               style: TextStyle(
//                   color: Color.fromARGB(255, 83, 81, 81),
//                     fontSize: 12.0,
//                     fontWeight: FontWeight.bold)) ,),
//                     // ),
//           //           Container(
//           // width: 30.00 ,
//           // height:  30.00,
//           // decoration: new BoxDecoration(
//           //   image: new DecorationImage(
//           //     image: ExactAssetImage('assets/images/winner.png'),
//           //     fit: BoxFit.fitHeight,
//           //   ),
//           // )),
        
//       // ],
//       ) , angle: 270, 
//       positionFactor: 0.0,
//       )]
//     )]),
//     // SfCircularChart(
//     //   palette: <Color>[ Colors.green, Colors.redAccent, const Color.fromARGB(255, 101, 15, 239)],
//     //    margin: EdgeInsets.all(10),
//     //   // title:
//     //   //     ChartTitle(text: 'Indicateurs de Performance \n (KPIs)', textStyle: TextStyle(fontSize: 12)),
//     //   centerX: "50%",
//     //   legend:
//     //       Legend(isVisible: false,  overflowMode: LegendItemOverflowMode.wrap,  position: LegendPosition.right,  iconHeight:0, //isResponsive: true, //orientation: LegendItemOrientation.horizontal, shouldAlwaysShowScrollbar:true //textStyle: TextStyle(fontSize: 9.5, overflow: TextOverflow.ellipsis,),//offset: Offset(x, y) //alignment: ChartAlignment.far//isResponsive: true //offset: Offset(20, 40)
//     //       ),
//     //   tooltipBehavior: _tooltipBehavior,
//     //   series: <CircularSeries>[
//     //     RadialBarSeries<GDPData, String>(
//     //         radius: "80%",
//     //         // innerRadius: '50%',
//     //                                         useSeriesColor: true,
//     //                             trackOpacity: 0.3,
//     //                             // cornerStyle: CornerStyle.bothCurve,

//     //         // legendIconType: LegendIconType.,
//     //         dataSource: _chartData5,
//     //         xValueMapper: (GDPData data, _) => data.continent,
//     //         yValueMapper: (GDPData data, _) => data.gdp,
//     //         // dataLabelMapper: (GDPData data, _) => data.percentage,
//     //         dataLabelSettings: DataLabelSettings(isVisible: false),
//     //         enableTooltip: false,
//     //         // strokeWidth: 0.5,
//     //         maximumValue: 40000)
//     //   ],
//     // ),
//             ),
//     Flexible(
//       flex:1,
//       child:Padding(
//         padding: EdgeInsets.all(15),
//       child: Text(
//         _chartData1[0].continent,
//         style: TextStyle(
//           color: Color.fromARGB(255, 83, 81, 81),
//                     fontSize: 14.0,
//         ),
//       ),
//       ),
//     )
//           ],
//          ),
//      ),
//      ),
//      ],
//       ),
      
//     ),
//   ],
//       ),
//     ),

// Center(
//   child:Column(
//   crossAxisAlignment: CrossAxisAlignment.start,
//   mainAxisSize: MainAxisSize.max,
//   children: [
//     Padding(
//       padding: const EdgeInsets.only(left: 12.0),
//       child: 
//    Text(
//         "Objectifs",
//         style: TextStyle(
//           fontSize: 16,
//           fontWeight: FontWeight.bold,
//           color: Color(0xFF333645),
//         ),
//       ),
//     ),
//     SizedBox(height: 10,),
//     CarouselSlider(
//         options: CarouselOptions(
//             height: screenSize.height*0.2,
//             viewportFraction: 1,
//             autoPlay: true,
//             // aspectRatio: 3,
//             enlargeCenterPage: true,
//           ),
//           items: KPIs
            
//       ),
//   ],
//   ),
// ),



    // Center(
    // child:CarouselSlider(
    //     options: CarouselOptions(
    //         height: screenSize.height*0.65,
    //         viewportFraction: 1,
    //         autoPlay: true,
    //         // aspectRatio: 2.0,
    //         enlargeCenterPage: true,
    //       ),
    //       items: valuesWidget
            
    //   )


    // CardSlider(
    //     cards: valuesWidget,
    //     bottomOffset: .0003,
    //     cardHeight: 0.75,
    //     containerHeight: MediaQuery.of(context).size.height - 100,
    //     itemDotOffset: -0.05,
    //   ),
    // ),
   
    // Card(
    //   child: new Column(
    //     mainAxisSize: MainAxisSize.min,
    //     children: <Widget>[
    //       new Padding(
    //         padding: const EdgeInsets.only(top: 22.0, bottom: 8.0),
    //         child: new Text("Administrative",
    //             style: new TextStyle(
    //                 color: new Color.fromARGB(255, 117, 117, 117),
    //                 fontSize: 32.0,
    //                 fontWeight: FontWeight.bold)),
    //       ),
    //       new Divider(
    //         color: Colors.red,
    //       ),
    //       new Text("text")
    //     ],
    //   ),
    // ),
    ]
    ),
  ),
  );
}




Widget buildImage(String url) => Container(
        // margin: EdgeInsets.symmetric(horizontal: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                url,
                fit: BoxFit.fill,
              ),
              // Gradient overlay for better text visibility (if needed)
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.black.withOpacity(0.4), Colors.transparent],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              // Optional text on banner
              Positioned(
                bottom: 12,
                left: 16,
                child: Text(
                  'Special Offer',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    shadows: [
                      Shadow(color: Colors.black54, blurRadius: 4),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );








// This widget will be passed as Top Card's Widget.
  Widget topCardWidget() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(image: AssetImage("assets/images/me.png")),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
        SizedBox(height: 15),
        Text(
          'The Rock',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        SizedBox(height: 15),
        Text(
          'He asks, what your name is. But!',
          style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
              fontWeight: FontWeight.w500),
        ),
        SizedBox(height: 10),
      ],
    );
  }

  // This widget will be passed as Bottom Card's Widget.
  Widget bottomCardWidget() {
    return Text(
      'It doesn\'t matter \nwhat your name is.',
      style: TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      textAlign: TextAlign.center,
    );
  }

// Widget buildFloatingSearchBar() {
//   // final isPortrait = MediaQuery.of(context).orientation == Orientation.portrait;

//   return FloatingSearchBar(
//     backgroundColor: Colors.white,
//     hint: 'Search...',
//     scrollPadding: const EdgeInsets.only(top: 16, bottom: 56),
//     transitionDuration: const Duration(milliseconds: 800),
//     transitionCurve: Curves.easeInOut,
//     physics: const BouncingScrollPhysics(),
//     // axisAlignment: isPortrait ? 0.0 : -1.0,
//     openAxisAlignment: 0.0,
//     // width: isPortrait ? 600 : 500,
//     debounceDelay: const Duration(milliseconds: 500),
//     onQueryChanged: (query) {
//       // Call your model, bloc, controller here.
//     },
//     // Specify a custom transition to be used for
//     // animating between opened and closed stated.
//     transition: CircularFloatingSearchBarTransition(),
//     actions: [
//       FloatingSearchBarAction(
//         showIfOpened: false,
//         child: CircularButton(
//           icon: const Icon(Icons.place),
//           onPressed: () {},
//         ),
//       ),
//       FloatingSearchBarAction.searchToClear(
//         showIfClosed: false,
//       ),
//     ],
//     builder: (context, transition) {
//       return ClipRRect(
//         borderRadius: BorderRadius.circular(8),
//         child: Material(
//           color: Colors.white,
//           elevation: 4.0,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: Colors.accents.map((color) {
//               return Container(height: 112, color: color);
//             }).toList(),
//           ),
//         ),
//       );
//     },
//   );
// }
 List<GDPData> getChartData1() {

    final List<GDPData> chartData = [
      GDPData('Taux de conversion des clients', 11600, (11600/40000), "${((11600/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      GDPData('Nombre de leads générés', 19490,(19490/40000),"${((19490/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      GDPData('Nombre de RDV réalisés vs planifiés', 29000,(29000/40000),"${((29000/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      // GDPData('Europe', 23050),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
    ];
    return chartData;
  }
  List<GDPData> getChartData2() {
    final List<GDPData> chartData = [
      GDPData('Chiffre d’affaires généré (par commercial)', 25600, (25600/40000), "${((25600/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      GDPData('Chiffre d’affaires généré (par produit)', 9490, (9490/40000), "${((9490/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      GDPData('Chiffre d’affaires généré (par région)', 14000, (14000/40000),"${((14000/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      // GDPData('Europe', 23050),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
    ];
    return chartData;
  }
  List<GDPData> getChartData3() {
    final List<GDPData> chartData = [
      GDPData('Cycle de vente moyen', 32900, (32900/40000), "${((32900/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      GDPData('SIM (Cartes SIM vendues ou activées)', 10490, (10490/40000), "${((10490/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      // GDPData('Nombre de RDV réalisés vs planifiés', 29000),
      // GDPData('Europe', 23050),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
    ];
    return chartData;
  }
  List<GDPData> getChartData4() {
    final List<GDPData> chartData = [
      GDPData('Chiffre d’affaires généré', 25600, (25600/40000), "${((25600/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      GDPData('Nombre de prospection', 14500, (14500/40000), "${((14500/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      GDPData('Nombre de contrat signé', 35790, (35790/40000), "${((35790/40000)*100).toStringAsFixed(1).replaceAll(RegExp(r'.0'), '')}%"),
      // GDPData('Nombre de RDV réalisés vs planifiés', 29000),
      // GDPData('Europe', 23050),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
    ];
    return chartData;
  }
  List<GDPData> getChartData5() {
    final List<GDPData> chartData = [
      GDPData('Check in', 20000, (20000/40000), "${((20000/40000)*100).toStringAsFixed(1)}%"),
      // GDPData('Contrat Signé', 35790),
      // GDPData('Nombre de RDV réalisés vs planifiés', 29000),
      // GDPData('Europe', 23050),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
      // GDPData('N America', 24880),
      // GDPData('Asia', 34390),
    ];
    return chartData;
  }
}

class GDPData {
  GDPData(this.continent, this.gdp, this.value, this.percentage);
  final String continent;
  final int gdp;
  final double value;
  final String percentage;
}
  