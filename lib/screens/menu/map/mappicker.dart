// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:location/location.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';




// class LocationFormScreen extends StatefulWidget {
//   @override
//   _LocationFormScreenState createState() => _LocationFormScreenState();
// }

// class _LocationFormScreenState extends State<LocationFormScreen> {
//   final TextEditingController _locationController = TextEditingController();

//   Future<LocationData?> getCurrentLocation() async {
//     Location location = Location();

//     bool serviceEnabled = await location.serviceEnabled();
//     if (!serviceEnabled) {
//       serviceEnabled = await location.requestService();
//       if (!serviceEnabled) return null;
//     }

//     PermissionStatus permissionGranted = await location.hasPermission();
//     if (permissionGranted == PermissionStatus.denied) {
//       permissionGranted = await location.requestPermission();
//       if (permissionGranted != PermissionStatus.granted) return null;
//     }

//     return await location.getLocation();
//   }

//   void _fillWithCurrentLocation() async {
//     final location = await getCurrentLocation();
//     if (location != null) {
//       _locationController.text =
//           "${location.latitude}, ${location.longitude}";
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Location Picker Form")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextFormField(
//               readOnly: true,
//               controller: _locationController,
//               decoration: InputDecoration(
//                 labelText: "Location",
//                 suffixIcon: PopupMenuButton<String>(
//                   icon: Icon(Icons.location_on),
//                   onSelected: (value) async {
//                     if (value == 'current') {
//                       _fillWithCurrentLocation();
//                     } else if (value == 'map') {
//                       final LatLng? pickedLocation = await Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => MapPickerScreen()),
//                       );
//                       if (pickedLocation != null) {
//                         _locationController.text =
//                             "${pickedLocation.latitude}, ${pickedLocation.longitude}";
//                       }
//                     }
//                   },
//                   itemBuilder: (context) => [
//                     PopupMenuItem(value: 'current', child: Text('Use GPS')),
//                     PopupMenuItem(value: 'map', child: Text('Pick from Map')),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class MapPickerScreen extends StatefulWidget {
//   @override
//   _MapPickerScreenState createState() => _MapPickerScreenState();
// }

// class _MapPickerScreenState extends State<MapPickerScreen> {
//   LatLng? pickedLocation;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Pick a Location")),
//       body: GoogleMap(
//         initialCameraPosition: CameraPosition(
//           target: LatLng(36.75, 3.06), // Algiers default
//           zoom: 13,
//         ),
//         onTap: (LatLng location) {
//           setState(() {
//             pickedLocation = location;
//           });
//         },
//         markers: pickedLocation != null
//             ? {
//                 Marker(
//                   markerId: MarkerId("picked"),
//                   position: pickedLocation!,
//                 ),
//               }
//             : {},
//       ),
//       floatingActionButton: FloatingActionButton(
//         child: Icon(Icons.check),
//         onPressed: () {
//           if (pickedLocation != null) {
//             Navigator.pop(context, pickedLocation);
//           }
//         },
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';


class LocationFormScreen extends StatefulWidget {
  @override
  _LocationFormScreenState createState() => _LocationFormScreenState();
}

// class _LocationFormScreenState extends State<LocationFormScreen> with AutomaticKeepAliveClientMixin  {
//   @override
//   bool get wantKeepAlive => true;
//   LatLng? _selectedLocation;
//   final TextEditingController _locationController = TextEditingController();

//   void _pickLocationFromMap() async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(builder: (_) => MapPickerScreen()),
//     );

//     if (result != null && result is LatLng) {
//       setState(() {
//         _selectedLocation = result;
//         _locationController.text =
//             "${result.latitude.toStringAsFixed(5)}, ${result.longitude.toStringAsFixed(5)}";
//       });
//     }
//   }

//     Future<LocationData?> getCurrentLocation() async {
//     Location location = Location();

//     bool serviceEnabled = await location.serviceEnabled();
//     if (!serviceEnabled) {
//       serviceEnabled = await location.requestService();
//       if (!serviceEnabled) return null;
//     }

//     PermissionStatus permissionGranted = await location.hasPermission();
//     if (permissionGranted == PermissionStatus.denied) {
//       permissionGranted = await location.requestPermission();
//       if (permissionGranted != PermissionStatus.granted) return null;
//     }

//     return await location.getLocation();
//   }

//   void _fillWithCurrentLocation() async {
//     final location = await getCurrentLocation();
//     if (location != null) {
//       _locationController.text =
//           "${location.latitude}, ${location.longitude}";
//     }
//   }

//   @override
//   void dispose() {
//     _locationController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return 
//     // Scaffold(
//     //   appBar: AppBar(title: Text('Form with Map Picker')),
//     //   body: Padding(
//     //     padding: const EdgeInsets.all(16.0),
//     //     child: Column(
//     //       children: [
//             TextField(
//               controller: _locationController,
//               readOnly: true,
//               decoration: InputDecoration(
//                 labelText: 'Selected Location',
//                 // suffixIcon: IconButton(
//                 //   icon: Icon(Icons.map, color: Colors.green),
//                 //   onPressed: _pickLocationFromMap,
//                 // ),
//                 suffixIcon: PopupMenuButton<String>(
//                   icon: Icon(Icons.location_on),
//                   onSelected: (value) async {
//                     if (value == 'current') {
//                       _fillWithCurrentLocation();
//                     } else if (value == 'map') {
//                       final LatLng? pickedLocation = await Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                             builder: (context) => MapPickerScreen()),
//                       );
//                       if (pickedLocation != null) {
//                         _locationController.text =
//                             "${pickedLocation.latitude}, ${pickedLocation.longitude}";
//                       }
//                     }
//                   },
//                   itemBuilder: (context) => [
//                     PopupMenuItem(value: 'current', child: Text('Use GPS')),
//                     PopupMenuItem(value: 'map', child: Text('Pick from Map')),
//                   ],
//                 ),
              
            
//                 border: OutlineInputBorder(),
//               ),
//             );
//           //   SizedBox(height: 20),
//           //   ElevatedButton(
//           //     onPressed: () {
//           //       if (_selectedLocation != null) {
//           //         ScaffoldMessenger.of(context).showSnackBar(
//           //           SnackBar(content: Text('Location saved!')),
//           //         );
//           //       }
//           //     },
//           //     child: Text('Submit'),
//           //   )
//           // ],
//     //     ),
//     //   ),
//     // );
//   }
// }



class MapPickerScreen extends StatefulWidget {
  @override
  _MapPickerScreenState createState() => _MapPickerScreenState();
}

class _MapPickerScreenState extends State<MapPickerScreen> {
  LatLng _pickedLocation = LatLng(36.75, 3.06); // default location

  void _onTap(LatLng latlng) {
    setState(() {
      _pickedLocation = latlng;
    });
  }

  void _confirmLocation() {
    Navigator.pop(context, _pickedLocation);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text('Pick a Location')),
      body: FlutterMap(
        options: MapOptions(
          center: _pickedLocation,
          zoom: 13.0,
          onTap: (tapPosition, latlng) => _onTap(latlng),
        ),
        children: [
          TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.example.flutter_app',
          ),
          MarkerLayer(
            markers: [
              Marker(
                width: 40,
                height: 40,
                point: _pickedLocation,
                child: Icon(
    Icons.location_pin,
    size: 40,
    color: Colors.red,
  ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _confirmLocation,
        backgroundColor: Colors.green,
        child: Icon(Icons.check, color: Colors.white,),
      ),
    );
  }
}


class _LocationFormScreenState extends State<LocationFormScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  LatLng? _selectedLocation;
  final TextEditingController _locationController = TextEditingController();
  bool _isLoading = false;

  void _pickLocationFromMap() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MapPickerScreen()),
    );

    if (result != null && result is LatLng) {
      setState(() {
        _selectedLocation = result;
        _locationController.text =
            "${result.latitude.toStringAsFixed(5)}, ${result.longitude.toStringAsFixed(5)}";
      });
    }
  }

  Future<LocationData?> getCurrentLocation() async {
    Location location = Location();

    bool serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) return null;
    }

    PermissionStatus permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) return null;
    }

    return await location.getLocation();
  }

  void _fillWithCurrentLocation() async {
    setState(() => _isLoading = true);

    final location = await getCurrentLocation();
    if (location != null) {
      _locationController.text =
          "${location.latitude}, ${location.longitude}";
    }

    setState(() => _isLoading = false);
  }

  @override
  void dispose() {
    _locationController.dispose();
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
  super.build(context);

  return 
  // Padding(
  //   padding: const EdgeInsets.all(16.0),
  //   child: Column(
  //     children: [
        TextField(
          controller: _locationController,
          readOnly: true,
          decoration: InputDecoration(
            labelText: 'Selected Location',
            border: OutlineInputBorder(),
            suffixIcon: _isLoading
                ? Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                      ),
                    ),
                  )
                : PopupMenuButton<String>(
                    icon: Icon(Icons.location_on),
                    onSelected: (value) async {
                      setState(() {
                        _isLoading = true;
                      });

                      if (value == 'current') {
                        final location = await getCurrentLocation();
                        if (location != null) {
                          _locationController.text =
                              "${location.latitude}, ${location.longitude}";
                        }
                      } else if (value == 'map') {
                        final pickedLocation = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MapPickerScreen(),
                          ),
                        );
                        if (pickedLocation != null && pickedLocation is LatLng) {
                          _locationController.text =
                              "${pickedLocation.latitude}, ${pickedLocation.longitude}";
                        }
                      }

                      setState(() {
                        _isLoading = false;
                      });
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'current',
                        child: Text('Use GPS'),
                      ),
                      PopupMenuItem(
                        value: 'map',
                        child: Text('Pick from Map'),
                      ),
                    ],
                  ),
          ),
        );
        // const SizedBox(height: 20),
        // ElevatedButton(
        //   onPressed: () {
        //     if (_selectedLocation != null) {
        //       ScaffoldMessenger.of(context).showSnackBar(
        //         SnackBar(content: Text('Location saved!')),
        //       );
        //     }
        //   },
        //   child: Text('Submit'),
        // )
  //     ],
  //   ),
  // );
}

}
