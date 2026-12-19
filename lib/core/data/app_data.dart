import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../../features/preferences/travel_preferences.dart';
import 'destinations.dart';

/// The signed-in user's data, kept in memory and saved to Firestore at
/// users/{uid}. Screens read the static fields; the save methods write back.
class AppData {
  AppData._();

  static const currencies = ['USD', 'EUR', 'EGP', 'GBP', 'SAR'];
  static const _symbols = {
    'USD': '\$',
    'EUR': '€',
    'EGP': 'E£',
    'GBP': '£',
    'SAR': 'SAR ',
  };

  static String currency = 'USD';
  static double budget = 0;
  static List<String> interests = [];
  static List<String> preferredDestinations = [];
  static String? photoPath;

  /// False until the user has finished the Travel Preferences screen.
  static bool hasPreferences = false;

  static DocumentReference<Map<String, dynamic>>? get _doc {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return null;
    return FirebaseFirestore.instance.collection('users').doc(uid);
  }

  /// Currency symbol for the user's chosen currency, e.g. "E£".
  static String get symbol => _symbols[currency] ?? '$currency ';

  /// Formats an amount in the user's currency, e.g. "E£1200".
  static String money(num amount) => '$symbol${amount.toStringAsFixed(0)}';

  /// Clears everything (used on sign-out and before loading another user).
  static void reset() {
    currency = 'USD';
    budget = 0;
    interests = [];
    preferredDestinations = [];
    photoPath = null;
    hasPreferences = false;
    destinations = buildCatalog();
    bucketList = [];
  }

  /// Loads the signed-in user's data from Firestore.
  static Future<void> load() async {
    reset();
    final doc = _doc;
    if (doc == null) return;
    try {
      final data = (await doc.get()).data();
      if (data == null) return;

      currency = currencies.contains(data['currency'])
          ? data['currency']
          : 'USD';
      final rawBudget = data['budget'];
      budget = rawBudget is num
          ? rawBudget.toDouble()
          : double.tryParse('$rawBudget') ?? 0;
      interests = List<String>.from(data['interests'] ?? const []);
      preferredDestinations =
          List<String>.from(data['destinations'] ?? const []);
      photoPath = data['photoPath'];
      hasPreferences = data['hasPreferences'] ?? interests.isNotEmpty;

      for (final raw in (data['bucketList'] as List? ?? const [])) {
        final m = Map<String, dynamic>.from(raw as Map);
        Destination? match;
        if (!(m['custom'] ?? false)) {
          for (final d in destinations) {
            if (d.name == m['name']) match = d;
          }
        }
        if (match != null) {
          match.applySaved(m);
          bucketList.add(match);
        } else {
          bucketList.add(Destination.fromMap(m));
        }
      }
    } catch (e) {
      debugPrint('Could not load user data: $e');
    }
  }

  /// Creates the user's document right after registering.
  static Future<void> createUser(String name, String email) =>
      _save({'name': name, 'email': email, 'createdAt': FieldValue.serverTimestamp()});

  static Future<void> savePreferences(TravelPreferences prefs) {
    budget = prefs.budget;
    currency = prefs.currency;
    interests = prefs.interests;
    preferredDestinations = prefs.destinations;
    hasPreferences = true;
    return _save({...prefs.toMap(), 'hasPreferences': true});
  }

  static Future<void> saveProfile({
    required String name,
    required double budget,
    required String currency,
    String? photoPath,
  }) {
    AppData.budget = budget;
    AppData.currency = currency;
    AppData.photoPath = photoPath;
    return _save({
      'name': name,
      'budget': budget,
      'currency': currency,
      'photoPath': photoPath,
    });
  }

  /// Saves the bucket list, including each trip's budget and visited status.
  static Future<void> saveBucketList() =>
      _save({'bucketList': bucketList.map((d) => d.toMap()).toList()});

  /// Adds or removes a destination from the bucket list and saves.
  static void toggleBucket(Destination d) {
    if (bucketList.contains(d)) {
      bucketList.remove(d);
    } else {
      // Catalog prices are in USD, so only use them as a starting estimate
      // when the user budgets in USD.
      if (d.estimated == 0 && currency == 'USD') d.estimated = d.price.toDouble();
      bucketList.add(d);
    }
    saveBucketList();
  }

  static void toggleVisited(Destination d) {
    d.visited = !d.visited;
    if (bucketList.contains(d)) saveBucketList();
  }

  static Future<void> _save(Map<String, dynamic> data) async {
    final doc = _doc;
    if (doc == null) return;
    try {
      await doc.set(data, SetOptions(merge: true));
    } catch (e) {
      debugPrint('Could not save user data: $e');
    }
  }
}
