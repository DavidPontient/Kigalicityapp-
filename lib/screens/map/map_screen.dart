// lib/screens/map/map_screen.dart
//made sure to import the places and providers
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../providers/place_provider.dart';
import '../../models/place.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PlaceProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Map View")),
      body: StreamBuilder<List<Place>>(
        stream: provider.getPlaces(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return const Center(child: CircularProgressIndicator());
          final places = snapshot.data!;

          Set<Marker> markers = places
              .map(
                (place) => Marker(
                  markerId: MarkerId(place.id),
                  position: LatLng(place.latitude, place.longitude),
                  infoWindow: InfoWindow(
                    title: place.name,
                    snippet: place.category,
                  ),
                ),
              )
              .toSet();

          return GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: LatLng(
                -1.9441,
                30.0619,
              ), // This is jsuut kigali default center
              zoom: 12,
            ),
            markers: markers,
          );
        },
      ),
    );
  }
}
