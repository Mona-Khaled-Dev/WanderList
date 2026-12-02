import 'package:flutter/material.dart';
import '../../core/data/destinations.dart';
import '../../core/widgets/app_widgets.dart';
import 'budget_tracker_screen.dart';

class BudgetOverviewScreen extends StatefulWidget {
  const BudgetOverviewScreen({super.key});

  @override
  State<BudgetOverviewScreen> createState() => _BudgetOverviewScreenState();
}

class _BudgetOverviewScreenState extends State<BudgetOverviewScreen> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    double totalEstimated = 0, totalSpent = 0;
    for (var d in bucketList) {
      totalEstimated += d.estimated;
      totalSpent += d.spent();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Trip Budgets')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: colors.primary, borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('All trips', style: TextStyle(color: Colors.white70)),
                Text('\$${totalSpent.toStringAsFixed(0)} of \$${totalEstimated.toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.headlineLarge
                        ?.copyWith(color: Colors.white)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          for (var d in bucketList)
            DestinationTile(
              d: d,
              subtitle: 'Spent \$${d.spent().toStringAsFixed(0)} of \$${d.estimated.toStringAsFixed(0)}',
              trailing: Text('\$${d.remaining().toStringAsFixed(0)} left',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: d.remaining() < 0 ? colors.error : colors.secondary)),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (context) => BudgetTrackerScreen(destination: d)))
                  .then((value) => setState(() {})),
            ),
        ],
      ),
    );
  }
}