import 'package:flutter/material.dart';
import 'package:flutter_profile_picture/flutter_profile_picture.dart';
import 'package:video_player/video_player.dart';



 
class MyHeaderDrawer extends StatefulWidget {
  const MyHeaderDrawer({super.key});

  @override
  _MyHeaderDrawerState createState() => _MyHeaderDrawerState();
}

class _MyHeaderDrawerState extends State<MyHeaderDrawer> {
  late VideoPlayerController _controller;
   @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset("assets/videos/prez2.mp4");
  _controller.addListener(() {
      setState(() {});
    });
    _controller.setLooping(true);
    _controller.initialize().then((_) => setState(() {}));
    _controller.play();
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,//Colors.transparent,//Color(0xFF3FAE2A),//Colors.green[700],
      width: double.infinity,
      height: 200,
      // padding: EdgeInsets.only(top: 20.0),
      child:Stack(
    fit: StackFit.expand,
      children:[ 
         VideoPlayer(_controller),
      Container(
        color: Colors.black.withOpacity(0.5), // Adjust opacity here
      ),
        Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 10),
            child: ProfilePicture(
            name: 'Asma AID',
            role: 'Commercial',
            radius: 31,
            fontsize: 21,
            tooltip: true,
          ),
            // height: 70,
            // decoration: BoxDecoration(
            //   shape: BoxShape.circle,
            //   image: DecorationImage(
            //     image: AssetImage('assets/images/drew.jpg',),
            //     fit: BoxFit.contain,
            //   ),
            // ),
          ),
          Text(
            "Asma AID",
            style: TextStyle(color: Colors.white, fontSize:16),
          ),
          Text(
            "Commercial",
            style: TextStyle(
              color: Colors.white,//Colors.grey[200],
              fontSize: 12,
            ),
          ),
           Text(
            "+213 661208668",
            style: TextStyle(
              color: Colors.white,//Colors.grey[200],
              fontSize: 12,
            ),
          ),
        ],
      ),
      ],
      ),
    );
  }
}
