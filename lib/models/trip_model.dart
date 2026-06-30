import 'package:cloud_firestore/cloud_firestore.dart';

class TripModel {
  final String id;
  final String name;
  final String description;
  final String location;
  final String imageUrl;
  final String ownerId;
  final List members;
  final Timestamp startDate;
  final Timestamp endDate;
  final Timestamp createdAt;

  TripModel({
    required this.id,
    required this.name,
    required this.description,
    required this.location,
    required this.imageUrl,
    required this.ownerId,
    required this.members,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
  });

  factory TripModel.fromMap(
    Map<String, dynamic> map,
    String documentId,
  ) {
    return TripModel(
      id: documentId,
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      ownerId: map['ownerId'] ?? '',
      members: map['members'] ?? [],
      startDate: map['startDate'],
      endDate: map['endDate'],
      createdAt: map['createdAt'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'location': location,
      'imageUrl': imageUrl,
      'ownerId': ownerId,
      'members': members,
      'startDate': startDate,
      'endDate': endDate,
      'createdAt': createdAt,
    };
  }
}