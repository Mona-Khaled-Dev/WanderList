import 'package:flutter/material.dart';

import '../../core/data/destinations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/app_widgets.dart';

class DestinationDetailsScreen extends StatefulWidget {
  final Destination destination;

  const DestinationDetailsScreen({super.key, required this.destination});

  @override
  State<DestinationDetailsScreen> createState() =>
      _DestinationDetailsScreenState();
}

class _DestinationDetailsScreenState extends State<DestinationDetailsScreen> {
  Destination get d => widget.destination;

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
          Text('\$${value.toStringAsFixed(0)}'),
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
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(prefixText: '\$ '),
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

    if (result != null) setState(() => onSave(result));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            photo(d.image, height: 220),
            const SizedBox(height: 16),
            Text(d.name, style: text.headlineLarge),
            const SizedBox(height: 8),
            Text(d.description.isEmpty ? 'No description yet.' : d.description),
            _infoRow(Icons.location_on_outlined, d.country),
            _infoRow(
              Icons.format_quote_rounded,
              d.notes.isEmpty ? 'No personal notes.' : d.notes,
            ),
            _infoRow(
              Icons.payments_outlined,
              'Estimated budget: \$${d.estimated.toStringAsFixed(0)}',
            ),
            const SizedBox(height: 24),
            Text('Trip details', style: text.titleMedium),
            _costRow('Flights', d.flights, (v) => d.flights = v),
            _costRow('Hotel', d.hotel, (v) => d.hotel = v),
            _costRow('Transport', d.transport, (v) => d.transport = v),
            _costRow('Food', d.food, (v) => d.food = v),
            const Divider(),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Remaining budget'),
              trailing: Text(
                '\$${d.remaining().toStringAsFixed(0)}',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: d.remaining() < 0 ? AppColors.error : AppColors.soot,
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () => setState(() => d.visited = !d.visited),
              icon: Icon(d.visited ? Icons.undo : Icons.check_circle_outline),
              label: Text(
                d.visited ? 'Visited (tap to undo)' : 'Mark as Visited',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
