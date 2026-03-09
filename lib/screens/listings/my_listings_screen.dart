// make sure this are uimprotet correctly
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/place_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/place.dart';
import '../details/place_detail_screen.dart';

class MyListingsScreen extends StatefulWidget {
  const MyListingsScreen({super.key});

  @override
  State<MyListingsScreen> createState() => _MyListingsScreenState();
}

class _MyListingsScreenState extends State<MyListingsScreen> {
  String selectedCategory = 'ALL';

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final provider = Provider.of<PlaceProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Listings"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.logout();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Category filter
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Row(
              children:
                  [
                        'ALL',
                        'Restaurant',
                        'Hotel',
                        'Shop',
                        'Hospital',
                        'Library',
                        'Police Station',
                        'Park',
                        'Cafe',
                        'Tourist Attraction',
                      ]
                      .map(
                        (cat) => Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: selectedCategory == cat,
                            selectedColor: Colors.blueAccent.shade200,
                            onSelected: (_) =>
                                setState(() => selectedCategory = cat),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),
          Expanded(
            child: StreamBuilder<List<Place>>(
              stream: provider.getPlaces(
                userId: auth.user?.uid,
                category: selectedCategory == 'ALL' ? null : selectedCategory,
              ),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final places = snapshot.data!;
                if (places.isEmpty) {
                  return const Center(child: Text("No listings yet"));
                }

                return ListView.builder(
                  itemCount: places.length,
                  itemBuilder: (context, index) {
                    final place = places[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      child: ListTile(
                        title: Text(place.name),
                        subtitle: Text('${place.category} • ${place.address}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => provider.deletePlace(place.id),
                        ),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PlaceDetailScreen(place: place),
                          ),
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
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => Navigator.pushNamed(context, '/add_listing'),
      ),
    );
  }
}
