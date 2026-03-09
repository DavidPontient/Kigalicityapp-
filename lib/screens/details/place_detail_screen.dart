import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/place.dart';

class PlaceDetailScreen extends StatelessWidget {
  final Place place;

  const PlaceDetailScreen({super.key, required this.place});

  void openNavigation() async {
    final url =
        "https://www.google.com/maps/dir/?api=1&destination=${place.latitude},${place.longitude}";

    await launchUrl(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(place.name)),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            place.name,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Text("Category: ${place.category}"),
          Text("Address: ${place.address}"),
          Text("Contact: ${place.contact}"),

          const SizedBox(height: 10),

          Text(place.description),

          const SizedBox(height: 20),

          SizedBox(
            height: 250,
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(place.latitude, place.longitude),
                zoom: 15,
              ),
              markers: {
                Marker(
                  markerId: MarkerId(place.id),
                  position: LatLng(place.latitude, place.longitude),
                ),
              },
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: openNavigation,
            child: const Text("Navigate with Google Maps"),
          ),
        ],
      ),
    );
  }
}
