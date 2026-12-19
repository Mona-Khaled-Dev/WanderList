import 'package:flutter/material.dart';

import '../../core/data/app_data.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/bottom_navbar.dart';
import 'travel_preferences.dart';

class TravelPreferencesScreen extends StatefulWidget {
  const TravelPreferencesScreen({super.key});

  @override
  State<TravelPreferencesScreen> createState() =>
      _TravelPreferencesScreenState();
}

class _InterestOption {
  final String label;
  final IconData icon;
  const _InterestOption(this.label, this.icon);
}

class _TravelPreferencesScreenState extends State<TravelPreferencesScreen> {

  static const _suggested = [
    'Paris', 'Tokyo', 'Dubai', 'Rome', 'Bali', 'Istanbul', 'Cairo', 'Swiss Alps',
  ];

  static const _interestOptions = [
    _InterestOption('Beaches', Icons.beach_access),
    _InterestOption('Adventure', Icons.terrain),
    _InterestOption('Culture & History', Icons.museum),
    _InterestOption('Food', Icons.restaurant),
    _InterestOption('Nightlife', Icons.nightlife),
    _InterestOption('Nature', Icons.park),
    _InterestOption('Shopping', Icons.shopping_bag),
    _InterestOption('Relaxation', Icons.spa),
    _InterestOption('Photography', Icons.photo_camera),
  ];

  final _formKey = GlobalKey<FormState>();
  final _budgetCtrl = TextEditingController();
  final _destCtrl = TextEditingController();

  String _currency = AppData.currency;
  final List<String> _destinations = List.of(AppData.preferredDestinations);
  final Set<String> _interests = AppData.interests.toSet();

  bool _showSelectionErrors = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    if (AppData.budget > 0) {
      _budgetCtrl.text = AppData.budget.toStringAsFixed(0);
    }
  }

  @override
  void dispose() {
    _budgetCtrl.dispose();
    _destCtrl.dispose();
    super.dispose();
  }

  void _addDestination(String raw) {
    final value = raw.trim();
    if (value.isEmpty) return;
    final exists =
        _destinations.any((d) => d.toLowerCase() == value.toLowerCase());
    if (!exists) setState(() => _destinations.add(value));
    _destCtrl.clear();
  }

  Future<void> _save() async {
    final formOk = _formKey.currentState!.validate();
    setState(() => _showSelectionErrors = true);
    if (!formOk || _destinations.isEmpty || _interests.isEmpty) return;

    setState(() => _saving = true);
    await AppData.savePreferences(TravelPreferences(
      budget: double.parse(_budgetCtrl.text.trim()),
      currency: _currency,
      destinations: List.of(_destinations),
      interests: _interests.toList(),
    ));
    if (!mounted) return;

    // Clear the stack so "back" doesn't return to the setup screens.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
      (route) => false,
    );
  }

  Widget _sectionTitle(String text, IconData icon) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Text(text, style: theme.textTheme.titleMedium),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Travel Preferences'),
      ),
      // During first-time setup there is no navbar yet; when editing later
      // (from Settings) it shows like on every other screen.
      bottomNavigationBar:
          AppData.hasPreferences ? const AppBottomNav() : null,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tell us how you love to travel',
                    style: theme.textTheme.titleLarge),
                const SizedBox(height: 4),
                Text("We'll use this to personalise your trip ideas.",
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: scheme.outline)),
                const SizedBox(height: 28),

                // ---------- Budget ----------
                _sectionTitle('Estimated budget', Icons.account_balance_wallet),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextFormField(
                        controller: _budgetCtrl,
                        keyboardType: const TextInputType.numberWithOptions(
                            decimal: true),
                        validator: Validators.budget,
                        decoration: const InputDecoration(
                          labelText: 'Total budget',
                          prefixIcon: Icon(Icons.payments_outlined),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: DropdownButtonFormField<String>(
                        initialValue: _currency,
                        decoration:
                            const InputDecoration(labelText: 'Currency'),
                        items: AppData.currencies
                            .map((c) =>
                                DropdownMenuItem(value: c, child: Text(c)))
                            .toList(),
                        onChanged: (v) =>
                            setState(() => _currency = v ?? _currency),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),

                // ---------- Destinations ----------
                _sectionTitle('Preferred destinations', Icons.place),
                TextField(
                  controller: _destCtrl,
                  textInputAction: TextInputAction.done,
                  onSubmitted: _addDestination,
                  decoration: InputDecoration(
                    labelText: 'Add a country, city or area',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.add_circle, color: scheme.primary),
                      onPressed: () => _addDestination(_destCtrl.text),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                if (_destinations.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: _destinations
                        .map((d) => Chip(
                              avatar: const Icon(Icons.location_on, size: 18),
                              label: Text(d),
                              onDeleted: () =>
                                  setState(() => _destinations.remove(d)),
                            ))
                        .toList(),
                  ),
                if (_showSelectionErrors && _destinations.isEmpty)
                  Text('Add at least one destination',
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: scheme.error)),
                const SizedBox(height: 12),
                Text('Popular picks', style: theme.textTheme.bodySmall),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: _suggested
                      .map((s) => ActionChip(
                            label: Text(s),
                            onPressed: () => _addDestination(s),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 28),

                // ---------- Interests ----------
                _sectionTitle('Travel interests', Icons.favorite),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _interestOptions.map((option) {
                    final selected = _interests.contains(option.label);
                    return FilterChip(
                      avatar: Icon(option.icon, size: 18),
                      label: Text(option.label),
                      selected: selected,
                      onSelected: (value) => setState(() {
                        if (value) {
                          _interests.add(option.label);
                        } else {
                          _interests.remove(option.label);
                        }
                      }),
                    );
                  }).toList(),
                ),
                if (_showSelectionErrors && _interests.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text('Pick at least one interest',
                        style: theme.textTheme.bodySmall
                            ?.copyWith(color: scheme.error)),
                  ),
                const SizedBox(height: 32),

                ElevatedButton(
                  onPressed: _saving ? null : _save,
                  child: _saving
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(strokeWidth: 2.5),
                        )
                      : const Text('Save & Continue'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
