import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/place_provider.dart';
import '../../models/place.dart';
import '../details/place_detail_screen.dart';

class DirectoryScreen extends StatefulWidget {
  const DirectoryScreen({super.key});

  @override
  State<DirectoryScreen> createState() => _DirectoryScreenState();
}

class _DirectoryScreenState extends State<DirectoryScreen> {
  String selectedCategory = 'ALL';

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PlaceProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Directory")),
      body: Column(
        children: [
          // Ytrying to implement searh and filter widgeeeet here
          DropdownButton<String>(
            value: selectedCategory,
            items: [
              'ALL',
              'Restaurant',
              'Cafe',
              'Hospital',
              'Police Station',
              'Library',
              'Park',
              'Tourist Attraction',
            ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (val) {
              setState(() {
                selectedCategory = val!;
              });
            },
          ),
          Expanded(
            child: StreamBuilder<List<Place>>(
              stream: provider.getPlaces(
                category: selectedCategory == 'ALL' ? null : selectedCategory,
              ),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final places = snapshot.data!;
                if (places.isEmpty) {
                  return const Center(child: Text("No listings found"));
                }

                return ListView.builder(
                  itemCount: places.length,
                  itemBuilder: (context, index) {
                    final place = places[index];
                    return ListTile(
                      title: Text(place.name),
                      subtitle: Text(place.category),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PlaceDetailScreen(place: place),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
