import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String name;
  final String email;
  final String budget;
  final String currency;
  final String? photoUrl;
  final int countriesVisited;
  final int destinationsVisited;
  final int bucketListCount;
  final int reviewsWritten;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.budget,
    required this.currency,
    this.photoUrl,
    this.countriesVisited = 0,
    this.destinationsVisited = 0,
    this.bucketListCount = 0,
    this.reviewsWritten = 0,
  });

  factory UserModel.fromDoc(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return UserModel(
      uid: doc.id,
      name: d['name'] ?? '',
      email: d['email'] ?? '',
      budget: d['budget'] ?? '0',
      currency: d['currency'] ?? 'E£',
      photoUrl: d['photoUrl'],
      countriesVisited: d['countriesVisited'] ?? 0,
      destinationsVisited: d['destinationsVisited'] ?? 0,
      bucketListCount: d['bucketListCount'] ?? 0,
      reviewsWritten: d['reviewsWritten'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'email': email,
    'budget': budget,
    'currency': currency,
    'photoUrl': photoUrl,
    'countriesVisited': countriesVisited,
    'destinationsVisited': destinationsVisited,
    'bucketListCount': bucketListCount,
    'reviewsWritten': reviewsWritten,
  };
}