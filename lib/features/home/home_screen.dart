import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../core/data/app_data.dart';
import '../../core/data/destinations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_widgets.dart';
import '../budget/budget_overview_screen.dart';
import '../destination_details/destination_details.dart';

class HomeScreen extends StatefulWidget {
  /// Switches the bottom bar to another tab (2 = Bucket List, 3 = Profile).
  final ValueChanged<int>? onTabTap;

  const HomeScreen({super.key, this.onTabTap});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final searchController = TextEditingController();
  String search = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void toggleBucket(Destination d) => setState(() => AppData.toggleBucket(d));

  // Opens a screen, then refreshes Home when the user comes back
  void open(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    ).then((value) {
      if (mounted) setState(() {});
    });
  }

  void openDetails(Destination d) => open(DestinationDetailsScreen(destination: d));

  @override
  Widget build(BuildContext context) {
    final title = Theme.of(context).textTheme.titleLarge;
    // Feature one of the places the user picked in Travel Preferences
    final featured = featuredFor(AppData.preferredDestinations);
    final query = search.toLowerCase();
    final results = destinations.where(
      (d) =>
          d.name.toLowerCase().contains(query) ||
          d.country.toLowerCase().contains(query),
    );
    final recommended = recommendedFor(
      AppData.interests,
      places: AppData.preferredDestinations,
      except: featured,
    );
    final firstName =
        (FirebaseAuth.instance.currentUser?.displayName ?? '').split(' ').first;

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Logo banner
          Container(
            padding: const EdgeInsets.fromLTRB(20, 36, 20, 16),
            decoration: const BoxDecoration(
              color: AppColors.soot,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: SafeArea(
              bottom: false,
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  Column(
                    children: [
                      // Zoom in to trim the empty space around the logo
                      ClipRect(
                        child: Transform.scale(
                          scale: 1.5,
                          child: Image.asset(
                            'assets/images/logo.png',
                            height: 130,
                          ),
                        ),
                      ),
                      Text(
                        firstName.isEmpty
                            ? 'Welcome back!'
                            : 'Welcome back, $firstName!',
                        style: title?.copyWith(color: Colors.white),
                      ),
                    ],
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () => widget.onTabTap?.call(3),
                      child: const UserAvatar(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: searchController,
                  onChanged: (value) => setState(() => search = value),
                  decoration: InputDecoration(
                    hintText: 'Search destinations',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: search.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () => setState(() {
                              searchController.clear();
                              search = '';
                            }),
                          ),
                  ),
                ),
                const SizedBox(height: 20),

                // While searching: show results only
                if (search.isNotEmpty) ...[
                  if (results.isEmpty) const Text('No destinations found.'),
                  for (var d in results)
                    DestinationTile(
                      d: d,
                      subtitle: priceLabel(d),
                      onTap: () => openDetails(d),
                      trailing: IconButton(
                        icon: Icon(
                          bucketList.contains(d)
                              ? Icons.favorite
                              : Icons.favorite_border,
                        ),
                        onPressed: () => toggleBucket(d),
                      ),
                    ),
                ] else ...[
                  Text('Featured Destination', style: title),
                  const SizedBox(height: 12),
                  PhotoCard(
                    d: featured,
                    height: 200,
                    onTap: () => openDetails(featured),
                    onHeart: () => toggleBucket(featured),
                  ),
                  const SizedBox(height: 24),

                  Text('Recommended for You', style: title),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        for (var d in recommended)
                          Container(
                            width: 160,
                            margin: const EdgeInsets.only(right: 12),
                            child: PhotoCard(
                              d: d,
                              height: 200,
                              onTap: () => openDetails(d),
                              onHeart: () => toggleBucket(d),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.bookmark),
                          label: const Text('Bucket List'),
                          onPressed: () => widget.onTabTap?.call(2),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.account_balance_wallet),
                          label: const Text('Trip Budgets'),
                          onPressed: () => open(const BudgetOverviewScreen()),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  Text('My Bucket List', style: title),
                  const SizedBox(height: 12),
                  if (bucketList.isEmpty)
                    const Text('Tap the heart on any destination to save it here.'),
                  for (var d in bucketList)
                    DestinationTile(
                      d: d,
                      subtitle: d.visited ? 'Visited' : 'To Visit',
                      onTap: () => openDetails(d),
                      trailing: IconButton(
                        icon: Icon(
                          d.visited
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                        ),
                        onPressed: () =>
                            setState(() => AppData.toggleVisited(d)),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
