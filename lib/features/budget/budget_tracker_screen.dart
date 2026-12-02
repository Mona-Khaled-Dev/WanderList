import 'package:flutter/material.dart';
import '../../core/data/destinations.dart';
import '../../core/widgets/app_widgets.dart';

class BudgetTrackerScreen extends StatefulWidget {
  final Destination destination;

  const BudgetTrackerScreen({super.key, required this.destination});

  @override
  State<BudgetTrackerScreen> createState() => _BudgetTrackerScreenState();
}

class _BudgetTrackerScreenState extends State<BudgetTrackerScreen> {
  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    final colors = Theme.of(context).colorScheme;
    final over = d.remaining() < 0;
    final progress =
    d.estimated == 0 ? 0.0 : (d.spent() / d.estimated).clamp(0.0, 1.0).toDouble();

    return Scaffold(
      appBar: AppBar(title: Text('${d.name} Budget')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          photo(d.image, height: 180),
          const SizedBox(height: 16),

          // Summary card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
                color: colors.primary, borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Remaining balance', style: TextStyle(color: Colors.white70)),
                Text('\$${d.remaining().toStringAsFixed(0)}',
                    style: Theme.of(context).textTheme.headlineLarge
                        ?.copyWith(color: over ? colors.error : Colors.white)),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(10),
                  backgroundColor: Colors.white24,
                  color: over ? colors.error : colors.secondary,
                ),
                const SizedBox(height: 8),
                Text('\$${d.spent().toStringAsFixed(0)} spent of '
                    '\$${d.estimated.toStringAsFixed(0)}'
                    '${over ? '  ·  Over budget!' : ''}',
                    style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(height: 24),

          field('Estimated budget', Icons.savings, d.estimated, (v) => d.estimated = v),
          Text('Expenses', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          field('Flights', Icons.flight, d.flights, (v) => d.flights = v),
          field('Hotel', Icons.hotel, d.hotel, (v) => d.hotel = v),
          field('Transportation', Icons.directions_car, d.transport, (v) => d.transport = v),
          field('Food & activities', Icons.restaurant, d.food, (v) => d.food = v),
        ],
      ),
    );
  }

  // One money input; saves into the trip and refreshes the summary
  Widget field(String label, IconData icon, double value, Function(double) save) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: value == 0 ? '' : value.toStringAsFixed(0),
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
            labelText: label, prefixText: '\$ ', prefixIcon: Icon(icon)),
        onChanged: (text) => setState(() => save(double.tryParse(text) ?? 0)),
      ),
    );
  }
}