/// Data model for what the user picks on the preferences screen.
class TravelPreferences {
  final double budget;
  final String currency;
  final List<String> destinations;
  final List<String> interests;

  const TravelPreferences({
    required this.budget,
    required this.currency,
    required this.destinations,
    required this.interests,
  });

  Map<String, dynamic> toMap() => {
        'budget': budget,
        'currency': currency,
        'destinations': destinations,
        'interests': interests,
      };
}
