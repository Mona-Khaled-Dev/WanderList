import 'package:flutter/material.dart';
import 'package:wanderlist/features/bucket%20list/bucket_list.dart';

import '../../core/theme/app_theme.dart';
import '../../core/data/destinations.dart';
import '../../core/widgets/app_widgets.dart';
import '../budget/budget_tracker_screen.dart';
import '../budget/budget_overview_screen.dart';
import '../profile/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final searchController = TextEditingController();
  String search = '';

  void toggleBucket(Destination d) {
    setState(() {
      if (bucketList.contains(d)) {
        bucketList.remove(d);
      } else {
        bucketList.add(d);
      }
    });
  }

  // Opens a screen, then refreshes Home when the user comes back
  void open(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    ).then((value) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final title = Theme.of(context).textTheme.titleLarge;
    final results = destinations.where(
      (d) => d.name.toLowerCase().contains(search.toLowerCase()),
    );
    final recommended = destinations.where(
      (d) => userInterests.contains(d.category) && d != destinations[0],
    );

    return Scaffold(
      body: ListView(
        children: [
          // Logo banner
          Container(
            padding: const EdgeInsets.fromLTRB(20, 36, 20, 16),
            decoration: const BoxDecoration(
              color: AppColors.soot,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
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
                      'Welcome back!',
                      style: title?.copyWith(color: Colors.white),
                    ),
                  ],
                ),
               Positioned(
                top: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfileScreen(),
                        ),
                        );
                        },
                        child: const CircleAvatar(
                          backgroundColor: AppColors.mist,
                          child: Icon(Icons.person),
                          ),
                          ),
                          ),
              ],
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
                    suffixIcon: IconButton(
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
                  for (var d in results)
                    DestinationTile(
                      d: d,
                      subtitle: '${d.country} · from \$${d.price}',
                      onTap: () => open(BudgetTrackerScreen(destination: d)),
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
                    d: destinations[0],
                    height: 200,
                    onTap: () =>
                        open(BudgetTrackerScreen(destination: destinations[0])),
                    onHeart: () => toggleBucket(destinations[0]),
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
                              onTap: () =>
                                  open(BudgetTrackerScreen(destination: d)),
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
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BucketListScreen(),
                              ),
                            );
                          }, // teammate's screen (F)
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
                  for (var d in bucketList)
                    DestinationTile(
                      d: d,
                      subtitle: d.visited ? 'Visited' : 'To Visit',
                      onTap: () => open(BudgetTrackerScreen(destination: d)),
                      trailing: IconButton(
                        icon: Icon(
                          d.visited
                              ? Icons.check_circle
                              : Icons.radio_button_unchecked,
                        ),
                        onPressed: () => setState(() => d.visited = !d.visited),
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
