// lib/services/firestore_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/place.dart';

class FirestoreService {
  final CollectionReference places = FirebaseFirestore.instance.collection(
    "places",
  );

  // Stream all places
  Stream<List<Place>> getPlaces({String? userId, String? category}) {
    Query query = places;
    if (userId != null) query = query.where('createdBy', isEqualTo: userId);
    if (category != null) query = query.where('category', isEqualTo: category);

    return query.snapshots().map(
      (snapshot) =>
          snapshot.docs.map((doc) => Place.fromFirestore(doc)).toList(),
    );
  }

  // Adding place i used this
  Future<void> addPlace(Place place) async {
    final docRef = places.doc();
    place.id = docRef.id;
    await docRef.set(place.toMap());
  }

  // Updating places i tried using teh future instance
  Future<void> updatePlace(Place place) async {
    await places.doc(place.id).update(place.toMap());
  }

  // Delete place
  Future<void> deletePlace(String id) async {
    await places.doc(id).delete();
  }
}
