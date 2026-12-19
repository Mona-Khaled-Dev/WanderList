import 'package:flutter_test/flutter_test.dart';
import 'package:wanderlist/core/data/destinations.dart';
import 'package:wanderlist/core/utils/validators.dart';

void main() {
  group('Validators', () {
    test('email', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('not-an-email'), isNotNull);
      expect(Validators.email('mona@example.com'), isNull);
    });

    test('password needs 6 characters', () {
      expect(Validators.password('12345'), isNotNull);
      expect(Validators.password('123456'), isNull);
    });

    test('budget must be a positive number', () {
      expect(Validators.budget('abc'), isNotNull);
      expect(Validators.budget('0'), isNotNull);
      expect(Validators.budget('1500'), isNull);
    });
  });

  group('Destination budget', () {
    test('spent and remaining', () {
      final d = Destination('Luxor', 'Egypt', 'Historical', '', 500,
          estimated: 1000, flights: 300, hotel: 200, transport: 50, food: 100);
      expect(d.spent(), 650);
      expect(d.remaining(), 350);
    });

    test('survives a save and load', () {
      final d = Destination('My place', 'Egypt', 'Other', '', 0,
          custom: true, notes: 'Go in spring', estimated: 800, visited: true);
      final copy = Destination.fromMap(d.toMap());
      expect(copy.name, 'My place');
      expect(copy.notes, 'Go in spring');
      expect(copy.estimated, 800);
      expect(copy.visited, isTrue);
      expect(copy.custom, isTrue);
    });
  });

  test('recommendations follow interests', () {
    final picks = recommendedFor(['Beaches']);
    expect(picks, isNotEmpty);
    expect(picks.every((d) => d.category == 'Beaches'), isTrue);
  });

  test('preferred places come first and can be a country', () {
    final picks = recommendedFor(['Beaches'], places: ['Egypt']);
    expect(picks.first.country, 'Egypt');
    expect(featuredFor(['Tokyo']).name, 'Tokyo');
    expect(featuredFor([]).name, destinations[0].name);
  });
}
