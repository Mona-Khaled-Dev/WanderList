import 'package:flutter/material.dart';

class DestinationDetailsScreen extends StatelessWidget {
  final String name;
  final String description;
  final String image;
  final double rating;
  final int reviews;

  const DestinationDetailsScreen({
    super.key,
    required this.name,
    required this.description,
    required this.image,
    required this.rating,
    required this.reviews,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Center(
        child: Text('Details for $name will go here.', style: const TextStyle(fontSize: 20)),
      ),
    );
  }
}