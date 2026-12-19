import 'package:flutter/material.dart';

import '../../core/data/app_data.dart';
import '../../core/data/destinations.dart';
import '../../core/widgets/app_widgets.dart';
import '../add_destination/add_destination.dart';
import '../budget/budget_overview_screen.dart';
import '../destination_details/destination_details.dart';

class BucketListScreen extends StatefulWidget {
  const BucketListScreen({super.key});

  @override
  State<BucketListScreen> createState() => _BucketListScreenState();
}

class _BucketListScreenState extends State<BucketListScreen> {
  // Open another screen, then refresh when we come back
  Future<void> _open(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bucket List'),
        actions: [
          IconButton(
            tooltip: 'Trip budgets',
            icon: const Icon(Icons.account_balance_wallet_outlined),
            onPressed: () => _open(const BudgetOverviewScreen()),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _open(const AddDestinationScreen()),
        child: const Icon(Icons.add),
      ),
      body: bucketList.isEmpty
          ? const Center(
              child: Text('Your bucket list is empty. Add a destination!'),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemCount: bucketList.length,
              itemBuilder: (context, index) {
                final d = bucketList[index];
                return Column(
                  children: [
                    PhotoCard(
                      d: d,
                      height: 170,
                      onTap: () =>
                          _open(DestinationDetailsScreen(destination: d)),
                      // The heart is filled for saved items, so tapping removes it
                      onHeart: () => setState(() => AppData.toggleBucket(d)),
                    ),
                    const SizedBox(height: 6),
                    // Tap the chip to switch between To Visit / Visited
                    ActionChip(
                      avatar: Icon(
                        d.visited ? Icons.check_circle : Icons.schedule,
                        size: 18,
                      ),
                      label: Text(d.visited ? 'Visited' : 'To Visit'),
                      onPressed: () => setState(() => AppData.toggleVisited(d)),
                    ),
                  ],
                );
              },
            ),
    );
  }
}
