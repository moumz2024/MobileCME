import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

class Company {
  final int id;
  final String name;
  final double latitude;
  final double longitude;

  Company({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
  });
}

class CompanyMapScreen extends StatefulWidget {
  final List<Company> companies;

  const CompanyMapScreen({super.key, required this.companies});

  @override
  _CompanyMapScreenState createState() => _CompanyMapScreenState();
}

class _CompanyMapScreenState extends State<CompanyMapScreen> {
   Position? _userPosition;
  List<Company> _filteredCompanies = [];
  double _filterRadiusKm = 5.0;

  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    _fetchLocationAndFilter();
  }

  Future<void> _fetchLocationAndFilter() async {
    try {
      Position position = await _determinePosition();

      setState(() {
        _userPosition = position;
        _applyDistanceFilter();
      });
    } catch (e) {
      debugPrint("Location error: $e");
    }
  }

  void _applyDistanceFilter() {
    if (_userPosition == null) return;

    final filtered = widget.companies.where((company) {
      final distance = Geolocator.distanceBetween(
        _userPosition!.latitude,
        _userPosition!.longitude,
        company.latitude,
        company.longitude,
      );
      return distance <= _filterRadiusKm * 1000;
    }).toList();

    filtered.sort((a, b) {
      final dA = Geolocator.distanceBetween(
          _userPosition!.latitude, _userPosition!.longitude, a.latitude, a.longitude);
      final dB = Geolocator.distanceBetween(
          _userPosition!.latitude, _userPosition!.longitude, b.latitude, b.longitude);
      return dA.compareTo(dB);
    });

    setState(() {
      _filteredCompanies = filtered;
    });
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) throw Exception('Location services disabled');

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) throw Exception('Permissions denied');
    if (permission == LocationPermission.deniedForever) {
      throw Exception('Permissions permanently denied');
    }

    return await Geolocator.getCurrentPosition();
  }

  void _focusOnCompany(Company company) {
    _mapController.move(LatLng(company.latitude, company.longitude), 16.5);
  }
void _showFilterDialog() {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [2, 5, 10, 20].map((km) {
            return ListTile(
              title: Text("$km km"),
              leading: Icon(
                _filterRadiusKm == km ? Icons.radio_button_checked : Icons.radio_button_off,
              ),
              onTap: () {
                setState(() {
                  _filterRadiusKm = km.toDouble();
                  _applyDistanceFilter();
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        ),
      );
    },
  );
}

  void _openNavigation(Company company) async {
    final url = Uri.parse(
      "https://www.google.com/maps/dir/?api=1"
      "&origin=${_userPosition!.latitude},${_userPosition!.longitude}"
      "&destination=${company.latitude},${company.longitude}"
      "&travelmode=driving",
    );
    // print("Launching URL: $url");
    // launchUrl(url, mode: LaunchMode.externalApplication);
    if (await launchUrl(url, mode: LaunchMode.externalApplication)) {
      // await launchUrl(url, mode: LaunchMode.externalApplication);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Launch Google Maps")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Could not launch Google Maps")),
      );
    }
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: const Text('Nearby Companies'),
  //       actions: [
  //         DropdownButton<double>(
  //           value: _filterRadiusKm,
  //           dropdownColor: Colors.white,
  //           underline: const SizedBox(),
  //           icon: const Icon(Icons.filter_alt, color: Colors.white),
  //           items: [2, 5, 10, 20].map((value) {
  //             return DropdownMenuItem<double>(
  //               value: value.toDouble(),
  //               child: Text("$value km"),
  //             );
  //           }).toList(),
  //           onChanged: (value) {
  //             setState(() {
  //               _filterRadiusKm = value!;
  //               _applyDistanceFilter();
  //             });
  //           },
  //         ),
  //       ],
  //     ),
  //     body: _userPosition == null
  //         ? const Center(child: CircularProgressIndicator())
  //         : Column(
  //             children: [
  //               // Map
  //               Expanded(
  //                 flex: 2,
  //                 child: FlutterMap(
  //                   mapController: _mapController,
  //                   options: MapOptions(
  //                     initialCenter: LatLng(_userPosition!.latitude, _userPosition!.longitude),
  //                     initialZoom: 14,
  //                   ),
  //                   children: [
  //                     TileLayer(
  //                       urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
  //                       userAgentPackageName: 'com.example.prospectra',
  //                     ),
  //                     MarkerLayer(
  //                       markers: [
  //                         // User location
  //                         Marker(
  //                           width: 40,
  //                           height: 40,
  //                           point: LatLng(_userPosition!.latitude, _userPosition!.longitude),
  //                           child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
  //                         ),
  //                         // Company markers
  //                         ..._filteredCompanies.map((company) {
  //                           return Marker(
  //                             width: 40,
  //                             height: 40,
  //                             point: LatLng(company.latitude, company.longitude),
  //                             child: const Icon(Icons.location_pin, color: Colors.red, size: 36),
  //                           );
  //                         }),
  //                       ],
  //                     ),
  //                   ],
  //                 ),
  //               ),
  //               // List of companies
  //               Expanded(
  //                 flex: 1,
  //                 child: _filteredCompanies.isEmpty
  //                     ? const Center(child: Text("No companies in this area"))
  //                     : ListView.builder(
  //                         itemCount: _filteredCompanies.length,
  //                         itemBuilder: (context, index) {
  //                           final company = _filteredCompanies[index];
  //                           final distance = Geolocator.distanceBetween(
  //                             _userPosition!.latitude,
  //                             _userPosition!.longitude,
  //                             company.latitude,
  //                             company.longitude,
  //                           );
  //                           return ListTile(
  //                             title: Text(company.name),
  //                             subtitle: Text("${(distance / 1000).toStringAsFixed(2)} km away"),
  //                             trailing: IconButton(
  //                               icon: const Icon(Icons.navigation, color: Colors.green),
  //                               onPressed: () => _openNavigation(company),
  //                             ),
  //                             onTap: () => _focusOnCompany(company),
  //                           );
  //                         },
  //                       ),
  //               ),
  //             ],
  //           ),
  //   );
  // }
  @override
Widget build(BuildContext context) {
  return SafeArea(
      top: false, // 👈 disables top padding
    child:
  Scaffold(
    backgroundColor: Colors.white,
    body: _userPosition == null
        ? const Center(child: CircularProgressIndicator(color: Colors.green, backgroundColor: Colors.white,))
        : Stack(
            children: [
              // Map
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: LatLng(
                    _userPosition!.latitude,
                    _userPosition!.longitude,
                  ),
                  initialZoom: 14,
                ),
                children: [
                  TileLayer(
                    urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                    userAgentPackageName: 'prospectra',
                  ),
                  MarkerLayer(
                    markers: [
                      // User marker
                      Marker(
                        width: 40,
                        height: 40,
                        point: LatLng(_userPosition!.latitude, _userPosition!.longitude),
                        child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
                      ),
                      // Company markers
                      ..._filteredCompanies.map((company) => Marker(
                            width: 40,
                            height: 40,
                            point: LatLng(company.latitude, company.longitude),
                            child: const Icon(Icons.location_pin, color: Colors.red, size: 36),
                          )),
                    ],
                  ),
                ],
              ),

              // Filter button
              Positioned(
                top: 40,
                right: 16,
                child: ElevatedButton.icon(
                  onPressed: _showFilterDialog,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 3,
                  ),
                  icon: const Icon(Icons.filter_alt),
                  label: Text("${_filterRadiusKm.toInt()} km"),
                ),
              ),

              // Company list
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: MediaQuery.of(context).size.height * 0.3,
                child: Container(
                  // color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10), // ✅ Add padding
                   decoration: const BoxDecoration(
    color: Colors.white,
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 8,
        offset: Offset(0, -2), // shadow from the top
      ),
    ],
    borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
  ),
  
                  child: _filteredCompanies.isEmpty
                      ? const Center(child: Text("No companies in this area"))
                      : ListView.builder(
                          padding: EdgeInsets.zero, // ✅ Removes unwanted space
                          itemCount: _filteredCompanies.length,
                          itemBuilder: (context, index) {
                            final company = _filteredCompanies[index];
                            final distance = Geolocator.distanceBetween(
                              _userPosition!.latitude,
                              _userPosition!.longitude,
                              company.latitude,
                              company.longitude,
                            );
                            return ListTile(
                              title: Text(company.name),
                              subtitle: Text("${(distance / 1000).toStringAsFixed(2)} km away"),
                              trailing: IconButton(
                                icon: const Icon(Icons.navigation, color: Colors.green),
                                onPressed: () => _openNavigation(company),
                              ),
                              onTap: () => _focusOnCompany(company),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
  ),
  );
}

}
//   Position? _userPosition;
//   List<Company> _sortedCompanies = [];

//   @override
//   void initState() {
//     super.initState();
//     _fetchLocationAndSort();
//   }

//   Future<void> _fetchLocationAndSort() async {
//     try {
//       Position position = await _determinePosition();

//       // Sort companies by distance
//       List<Company> sorted = List.from(widget.companies);
//       sorted.sort((a, b) {
//         double distanceA = Geolocator.distanceBetween(position.latitude, position.longitude, a.latitude, a.longitude);
//         double distanceB = Geolocator.distanceBetween(position.latitude, position.longitude, b.latitude, b.longitude);
//         return distanceA.compareTo(distanceB);
//       });

//       setState(() {
//         _userPosition = position;
//         _sortedCompanies = sorted;
//       });
//     } catch (e) {
//       debugPrint('Error getting location: $e');
//     }
//   }

//   Future<Position> _determinePosition() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) throw Exception('Location services are disabled.');

//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied) {
//         throw Exception('Location permissions are denied.');
//       }
//     }

//     if (permission == LocationPermission.deniedForever) {
//       throw Exception('Location permissions are permanently denied.');
//     }

//     return await Geolocator.getCurrentPosition();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Nearby Companies')),
//       body: _userPosition == null
//           ? const Center(child: CircularProgressIndicator())
//           : Column(
//               children: [
//                 // Map section
//                 Expanded(
//                   flex: 2,
//                   child: FlutterMap(
//                     options: MapOptions(
//                       initialCenter: LatLng(_userPosition!.latitude, _userPosition!.longitude),
//                       initialZoom: 15,
//                     ),
//                     children: [
//                       TileLayer(
//                         urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                         userAgentPackageName: 'com.example.prospectra',
//                       ),
//                       MarkerLayer(
//                         markers: [
//                           // User location marker
//                           Marker(
//                             width: 40,
//                             height: 40,
//                             point: LatLng(_userPosition!.latitude, _userPosition!.longitude),
//                             child: const Icon(Icons.my_location, color: Colors.blue, size: 36),
//                           ),
//                           // Company markers
//                           ..._sortedCompanies.map((company) {
//                             return Marker(
//                               width: 40,
//                               height: 40,
//                               point: LatLng(company.latitude, company.longitude),
//                               child: const Icon(Icons.location_on, color: Colors.red, size: 36),
//                             );
//                           }),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),

//                 // Company list section
//                 Expanded(
//                   flex: 1,
//                   child: ListView.builder(
//                     itemCount: _sortedCompanies.length,
//                     itemBuilder: (context, index) {
//                       final company = _sortedCompanies[index];
//                       final distance = Geolocator.distanceBetween(
//                         _userPosition!.latitude,
//                         _userPosition!.longitude,
//                         company.latitude,
//                         company.longitude,
//                       );
//                       return ListTile(
//                         title: Text(company.name),
//                         subtitle: Text("${(distance / 1000).toStringAsFixed(2)} km away"),
//                         leading: const Icon(Icons.business),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }





//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FlutterMap(
//         options: MapOptions(
//           center: LatLng(36.720465, 3.189733), // Bab Ezzouar
//           zoom: 14.0,
//         ),
//         children: [
//           TileLayer(
//             urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//             userAgentPackageName: 'com.example.prospectra',
//           ),
//           MarkerLayer(
//             markers: widget.companies.map((company) {
//               return Marker(
//                 width: 80,
//                 height: 80,
//                 point: LatLng(company.latitude, company.longitude),
//                 child: Icon(Icons.location_pin, color: Colors.red, size: 36),
//                 // builder: (ctx) => Icon(Icons.location_pin, color: Colors.red, size: 40),
//               );
//             }).toList(),
//           ),
//         ],
//       ),
//     );
//   }

// }



 // GoogleMapController? mapController;
  // Position? _currentPosition;
  // Set<Marker> _markers = {};

  // @override
  // void initState() {
  //   super.initState();
  //   _loadData();
  // }

  // Future<void> _loadData() async {
  //   Position position = await getCurrentLocation();
  //   _sortCompaniesByDistance(position);

  //   setState(() {
  //     _currentPosition = position;
  //     _markers = _createCompanyMarkers(position);
  //   });
  // }

  // Future<Position> getCurrentLocation() async {
  //   bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  //   if (!serviceEnabled) {
  //     throw Exception('Location services are disabled.');
  //   }

  //   LocationPermission permission = await Geolocator.checkPermission();
  //   if (permission == LocationPermission.denied) {
  //     permission = await Geolocator.requestPermission();
  //     if (permission == LocationPermission.denied) {
  //       throw Exception('Location permissions are denied');
  //     }
  //   }

  //   if (permission == LocationPermission.deniedForever) {
  //     throw Exception('Location permissions are permanently denied');
  //   }

  //   return await Geolocator.getCurrentPosition();
  // }

  // void _sortCompaniesByDistance(Position userPosition) {
  //   widget.companies.sort((a, b) {
  //     double distanceA = Geolocator.distanceBetween(
  //       userPosition.latitude,
  //       userPosition.longitude,
  //       a.latitude,
  //       a.longitude,
  //     );
  //     double distanceB = Geolocator.distanceBetween(
  //       userPosition.latitude,
  //       userPosition.longitude,
  //       b.latitude,
  //       b.longitude,
  //     );
  //     return distanceA.compareTo(distanceB);
  //   });
  // }

  // Set<Marker> _createCompanyMarkers(Position position) {
  //   return widget.companies.map((company) {
  //     return Marker(
  //       markerId: MarkerId(company.id.toString()),
  //       position: LatLng(company.latitude, company.longitude),
  //       infoWindow: InfoWindow(title: company.name),
  //       icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
  //     );
  //   }).toSet();
  // }

  // @override
  // Widget build(BuildContext context) {
  //   if (_currentPosition == null) {
  //     return const Center(child: CircularProgressIndicator());
  //   }

  //   return GoogleMap(
  //     onMapCreated: (controller) => mapController = controller,
  //     initialCameraPosition: CameraPosition(
  //       target: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
  //       zoom: 12,
  //     ),
  //     markers: _markers
  //       ..add(
  //         Marker(
  //           markerId: const MarkerId('me'),
  //           position: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
  //           infoWindow: const InfoWindow(title: 'You'),
  //           icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
  //         ),
  //       ),
  //     myLocationEnabled: true,
  //   );
  // }
