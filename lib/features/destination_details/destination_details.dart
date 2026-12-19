import 'package:flutter/material.dart';

import '../../core/data/app_data.dart';
import '../../core/data/destinations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_widgets.dart';
import '../../core/widgets/bottom_navbar.dart';

class DestinationDetailsScreen extends StatefulWidget {
  final Destination destination;

  const DestinationDetailsScreen({super.key, required this.destination});

  @override
  State<DestinationDetailsScreen> createState() =>
      _DestinationDetailsScreenState();
}

class _DestinationDetailsScreenState extends State<DestinationDetailsScreen> {
  Destination get d => widget.destination;
  bool get _saved => bucketList.contains(d);

  // Small helper: icon + text row
  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  // One line of the trip details; tap the pencil to edit the cost
  Widget _costRow(String label, double value, void Function(double) onSave) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(AppData.money(value)),
          IconButton(
            icon: const Icon(Icons.edit_outlined, size: 20),
            onPressed: () => _editCost(label, value, onSave),
          ),
        ],
      ),
    );
  }

  Future<void> _editCost(
    String label,
    double current,
    void Function(double) onSave,
  ) async {
    final controller = TextEditingController(
      text: current == 0 ? '' : current.toStringAsFixed(0),
    );

    final result = await showDialog<double>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(label),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(prefixText: '${AppData.symbol} '),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(
              ctx,
              double.tryParse(controller.text.trim()) ?? 0,
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (result != null && mounted) {
      setState(() => onSave(result < 0 ? 0 : result));
      if (_saved) AppData.saveBucketList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      bottomNavigationBar: const AppBottomNav(),
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: _saved ? 'Remove from bucket list' : 'Add to bucket list',
            icon: Icon(_saved ? Icons.favorite : Icons.favorite_border),
            onPressed: () => setState(() => AppData.toggleBucket(d)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            photo(d.image, height: 220),
            const SizedBox(height: 16),
            Text(d.name, style: text.headlineLarge),
            if (d.rating > 0)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 18),
                    const SizedBox(width: 4),
                    Text('${d.rating} (${d.reviews} reviews) · ${d.category}'),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Text(d.description.isEmpty ? 'No description yet.' : d.description),
            _infoRow(Icons.location_on_outlined, d.country),
            if (!d.custom)
              _infoRow(Icons.sell_outlined, 'Trips from about \$${d.price} (USD)'),
            _infoRow(
              Icons.format_quote_rounded,
              d.notes.isEmpty ? 'No personal notes.' : d.notes,
            ),
            const SizedBox(height: 24),
            Text('Trip budget', style: text.titleMedium),
            _costRow('Estimated budget', d.estimated, (v) => d.estimated = v),
            _costRow('Flights', d.flights, (v) => d.flights = v),
            _costRow('Hotel', d.hotel, (v) => d.hotel = v),
            _costRow('Transport', d.transport, (v) => d.transport = v),
            _costRow('Food', d.food, (v) => d.food = v),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Remaining budget'),
              trailing: Text(
                AppData.money(d.remaining()),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: d.remaining() < 0 ? AppColors.error : AppColors.soot,
                ),
              ),
            ),
            if (!_saved)
              const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text('Add this place to your bucket list to keep its budget.'),
              ),
            const SizedBox(height: 16),
            if (_saved)
              ElevatedButton.icon(
                onPressed: () => setState(() => AppData.toggleVisited(d)),
                icon: Icon(d.visited ? Icons.undo : Icons.check_circle_outline),
                label: Text(
                  d.visited ? 'Visited (tap to undo)' : 'Mark as Visited',
                ),
              )
            else
              ElevatedButton.icon(
                onPressed: () => setState(() => AppData.toggleBucket(d)),
                icon: const Icon(Icons.favorite_border),
                label: const Text('Add to bucket list'),
              ),
          ],
        ),
      ),
    );
  }
}
