import 'package:flutter/material.dart';
import 'package:wanderlist/core/theme/app_theme.dart';
import 'destination_details_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  // For search and filtering
  String _searchQuery = '';
  String _selectedCategory = 'All';

  final List<Map<String, dynamic>> _destinations = [
    {
      'name': 'Santorini',
      'category': 'Beaches',
      'description': 'White buildings, blue domes, and stunning sunsets.',
      'image': 'https://images.unsplash.com/photo-1613395877344-13d4a8e0d49e?w=500',
      'rating': 4.8,
      'reviews': 120,
    },
    {
      'name': 'Swiss Alps',
      'category': 'Mountains',
      'description': 'Breathtaking snowy peaks and world-class skiing.',
      'image': 'https://images.unsplash.com/photo-1531366936337-7c912a4589a7?w=500',
      'rating': 4.9,
      'reviews': 340,
    },
    {
      'name': 'Luxor',
      'category': 'Historical Places',
      'description': 'Ancient temples, ballon rides and traditional markets.',
      'image': 'https://wmf.imgix.net/images/26_EGY_Luxor_Temp_JPEG_Hero_EGY_Luxor_Temp.jpg?auto=format,compress&fit=max&w=4040',
      'rating': 4.9,
      'reviews': 510,
    },
    {
      'name': 'New York',
      'category': 'Cities',
      'description': 'The city that never sleeps. Times Square and Central Park.',
      'image': 'https://images.unsplash.com/photo-1496442226666-8d4d0e62e6e9?w=500',
      'rating': 4.6,
      'reviews': 500,
    },
    {
      'name': 'Maldives',
      'category': 'Beaches',
      'description': 'Crystal clear waters and overwater bungalows.',
      'image': 'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=500',
      'rating': 4.9,
      'reviews': 180,
    },
    {
      'name': 'Paris',
      'category': 'Cities',
      'description': 'The city of love, art, and the Eiffel Tower.',
      'image': 'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=500',
      'rating': 4.5,
      'reviews': 800,
    },
  ];

  final List<String> _categories = ['All', 'Beaches', 'Mountains', 'Cities', 'Historical Places'];

  @override
  Widget build(BuildContext context) {
    // Filter the destinations based on search and category
    final filteredDestinations = _destinations.where((dest) {
      final matchesSearch = dest['name'].toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'All' || dest['category'] == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Explore',
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold, fontSize: 28),
        ),
        centerTitle: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Where to next?',
                hintStyle: TextStyle(color: secondaryColor),
                prefixIcon: Icon(Icons.search, color: secondaryColor),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),

          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = _selectedCategory == category;

                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    selectedColor: primaryColor,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : textColor,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          Expanded(
            child: filteredDestinations.isEmpty
                ? Center(child: Text('No destinations found.', style: TextStyle(color: textColor)))
                : GridView.builder(
              padding: const EdgeInsets.all(16.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.75,
              ),
              itemCount: filteredDestinations.length,
              itemBuilder: (context, index) {
                final dest = filteredDestinations[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DestinationDetailsScreen(
                          name: dest['name'],
                          description: dest['description'],
                          image: dest['image'],
                          rating: dest['rating'],
                          reviews: dest['reviews'],
                        ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.network(
                              dest['image'],
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        // Destination Info
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                dest['name'],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: textColor,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 16),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${dest['rating']} (${dest['reviews']})',
                                    style: TextStyle(fontSize: 12, color: secondaryColor),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}