// lib/models/place.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class Place {
  String id;
  String name;
  String category;
  String address;
  String contact;
  String description;
  double latitude;
  double longitude;
  String createdBy;
  DateTime timestamp;

  Place({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.contact,
    required this.description,
    required this.latitude,
    required this.longitude,
    required this.createdBy,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'category': category,
      'address': address,
      'contact': contact,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'createdBy': createdBy,
      'timestamp': Timestamp.fromDate(timestamp),
    };
  }

  factory Place.fromFirestore(DocumentSnapshot doc) {
    final map = doc.data() as Map<String, dynamic>? ?? {};

    DateTime ts = DateTime.now();

    // Safe conversion for timestamp
    if (map['timestamp'] != null) {
      try {
        ts = (map['timestamp'] as Timestamp).toDate();
      } catch (e) {
        ts = DateTime.now();
      }
    }

    return Place(
      id: doc.id,
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      address: map['address'] ?? '',
      contact: map['contact'] ?? '',
      description: map['description'] ?? '',
      latitude: (map['latitude'] ?? 0).toDouble(),
      longitude: (map['longitude'] ?? 0).toDouble(),
      createdBy: map['createdBy'] ?? '',
      timestamp: ts,
    );
  }
}
