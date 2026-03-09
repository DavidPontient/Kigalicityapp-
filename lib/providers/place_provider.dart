import 'package:flutter/material.dart';
import '../models/place.dart';
import '../services/firestore_service.dart';

class PlaceProvider extends ChangeNotifier {
  final FirestoreService _service = FirestoreService();

  // Stream all places, optional filtering by userId or category
  Stream<List<Place>> getPlaces({String? userId, String? category}) {
    return _service.getPlaces().map((places) {
      var filtered = places;
      if (userId != null) {
        filtered = filtered.where((p) => p.createdBy == userId).toList();
      }
      if (category != null) {
        filtered = filtered.where((p) => p.category == category).toList();
      }
      return filtered;
    });
  }

  Future<void> addPlace(Place place) async {
    await _service.addPlace(place);
    notifyListeners();
  }

  Future<void> updatePlace(Place place) async {
    await _service.updatePlace(place);
    notifyListeners();
  }

  Future<void> deletePlace(String id) async {
    await _service.deletePlace(id);
    notifyListeners();
  }
}
