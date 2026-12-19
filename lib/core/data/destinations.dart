/// A place the user can explore, save to their bucket list and budget for.
class Destination {
  String name, country, category, image;

  /// Typical trip price in USD (catalog destinations only).
  int price;
  String description, notes;
  double rating;
  int reviews;
  bool visited;

  /// True for destinations the user added themselves.
  bool custom;

  // This trip's budget, in the user's currency
  double estimated, flights, hotel, transport, food;

  Destination(
    this.name,
    this.country,
    this.category,
    this.image,
    this.price, {
    this.description = '',
    this.notes = '',
    this.rating = 0,
    this.reviews = 0,
    this.visited = false,
    this.custom = false,
    this.estimated = 0,
    this.flights = 0,
    this.hotel = 0,
    this.transport = 0,
    this.food = 0,
  });

  double spent() => flights + hotel + transport + food;
  double remaining() => estimated - spent();

  Map<String, dynamic> toMap() => {
        'name': name,
        'country': country,
        'category': category,
        'image': image,
        'price': price,
        'description': description,
        'notes': notes,
        'visited': visited,
        'custom': custom,
        'estimated': estimated,
        'flights': flights,
        'hotel': hotel,
        'transport': transport,
        'food': food,
      };

  /// Copies the user's own fields (status, notes, budget) from saved data.
  void applySaved(Map<String, dynamic> m) {
    notes = m['notes'] ?? notes;
    visited = m['visited'] ?? false;
    estimated = _num(m['estimated']);
    flights = _num(m['flights']);
    hotel = _num(m['hotel']);
    transport = _num(m['transport']);
    food = _num(m['food']);
  }

  factory Destination.fromMap(Map<String, dynamic> m) {
    return Destination(
      m['name'] ?? '',
      m['country'] ?? '',
      m['category'] ?? 'Other',
      m['image'] ?? '',
      (m['price'] as num?)?.round() ?? 0,
      description: m['description'] ?? '',
      custom: m['custom'] ?? true,
    )..applySaved(m);
  }

  static double _num(dynamic v) =>
      v is num ? v.toDouble() : double.tryParse('$v') ?? 0;
}

const _assets = 'assets/images/';

/// A fresh copy of the built-in destinations (no user data on them).
List<Destination> buildCatalog() => [
      Destination('Santorini', 'Greece', 'Beaches', '${_assets}Santorini.jpg', 1200,
          description: 'White buildings, blue domes, and stunning sunsets.',
          rating: 4.8, reviews: 120),
      Destination('Bali', 'Indonesia', 'Beaches',
          '${_assets}Bali.jpg', 900,
          description: 'Rice terraces, jungle temples and surf beaches.',
          rating: 4.7, reviews: 260),
      Destination('Swiss Alps', 'Switzerland', 'Mountains',
          '${_assets}Swiss Alps.webp', 1500,
          description: 'Breathtaking snowy peaks and world-class skiing.',
          rating: 4.9, reviews: 340),
      Destination('Tokyo', 'Japan', 'Cities',
          '${_assets}Tokyo.jpg', 1400,
          description: 'Neon streets, quiet shrines and unforgettable food.',
          rating: 4.8, reviews: 420),
      Destination('Rome', 'Italy', 'Historical',
          '${_assets}Rome.jpg', 1000,
          description: 'The Colosseum, the Vatican and a pasta for every street.',
          rating: 4.7, reviews: 610),
      Destination('Paris', 'France', 'Cities', '${_assets}Paris.jpg', 1100,
          description: 'The city of love, art, and the Eiffel Tower.',
          rating: 4.5, reviews: 800),
      Destination('Giza Pyramids', 'Egypt', 'Historical',
          '${_assets}Giza Pyramids.jpg', 600,
          description: 'The last standing wonder of the ancient world.',
          rating: 4.8, reviews: 950),
      Destination('Luxor', 'Egypt', 'Historical', '${_assets}Luxor.jpg', 500,
          description: 'Ancient temples, balloon rides and traditional markets.',
          rating: 4.9, reviews: 510),
      Destination('New York', 'USA', 'Cities', '${_assets}New York.jpg', 1300,
          description: 'The city that never sleeps. Times Square and Central Park.',
          rating: 4.6, reviews: 500),
      Destination('Maldives', 'Maldives', 'Beaches', '${_assets}Maldives.jpg', 2000,
          description: 'Crystal clear waters and overwater bungalows.',
          rating: 4.9, reviews: 180),
      Destination('Dubai', 'UAE', 'Cities',
          '${_assets}Dubai.jpg', 1300,
          description: 'Sky-high towers, desert safaris and huge malls.',
          rating: 4.7, reviews: 720),
      Destination('Istanbul', 'Turkey', 'Cities',
          '${_assets}Istanbul.jpg', 800,
          description: 'Where Europe meets Asia: bazaars, mosques and the Bosphorus.',
          rating: 4.7, reviews: 640),
      Destination('Cairo', 'Egypt', 'Historical',
          '${_assets}Cairo.jpg', 550,
          description: 'Old mosques, Khan el-Khalili and the Egyptian Museum.',
          rating: 4.5, reviews: 480),
      Destination('Petra', 'Jordan', 'Historical',
          '${_assets}Petra.jpg', 900,
          description: 'A whole city carved into rose-red cliffs.',
          rating: 4.9, reviews: 390),
      Destination('Kyoto', 'Japan', 'Historical',
          '${_assets}Kyoto.jpg', 1400,
          description: 'Wooden streets, temples, gardens and tea houses.',
          rating: 4.8, reviews: 530),
      Destination('Machu Picchu', 'Peru', 'Historical',
          '${_assets}Machu Picchu.jpg', 1700,
          description: 'The lost Inca city high in the Andes.',
          rating: 4.9, reviews: 410),
      Destination('London', 'UK', 'Cities',
          '${_assets}London.jpg', 1500,
          description: 'Big Ben, free museums and the River Thames.',
          rating: 4.6, reviews: 870),
      Destination('Barcelona', 'Spain', 'Cities',
          '${_assets}Barcelona.jpg', 1000,
          description: 'Gaudi buildings, tapas and a city beach.',
          rating: 4.7, reviews: 690),
      Destination('Marrakech', 'Morocco', 'Cities',
          '${_assets}Marrakech.jpg', 700,
          description: 'Busy souks, riads and the Atlas Mountains nearby.',
          rating: 4.6, reviews: 350),
      Destination('Cape Town', 'South Africa', 'Cities',
          '${_assets}Cape Town.jpg', 1600,
          description: 'Table Mountain, penguins and wine country.',
          rating: 4.8, reviews: 300),
      Destination('Banff', 'Canada', 'Mountains',
          '${_assets}Banff.jpg', 1400,
          description: 'Turquoise lakes and Rocky Mountain hikes.',
          rating: 4.9, reviews: 270),
      Destination('Iceland', 'Iceland', 'Mountains',
          '${_assets}Iceland.jpg', 1800,
          description: 'Black sand beaches, waterfalls and the northern lights.',
          rating: 4.8, reviews: 310),
      Destination('Krabi', 'Thailand', 'Beaches',
          '${_assets}Krabi.jpg', 800,
          description: 'Limestone cliffs, longtail boats and island hopping.',
          rating: 4.7, reviews: 330),
      Destination('El Nido', 'Philippines', 'Beaches',
          '${_assets}El Nido.jpg', 900,
          description: 'Hidden lagoons and clear water in Palawan.',
          rating: 4.8, reviews: 210),
      Destination('Venice', 'Italy', 'Historical',
          '${_assets}Venice.jpg', 1200,
          description: 'Gondolas, canals and St. Mark\'s Square.',
          rating: 4.7, reviews: 760),
      Destination('Amsterdam', 'Netherlands', 'Cities',
          '${_assets}Amsterdam.jpg', 1100,
          description: 'Canal houses, bikes and world-famous museums.',
          rating: 4.6, reviews: 580),
      Destination('Prague', 'Czech Republic', 'Historical',
          '${_assets}Prague.jpg', 800,
          description: 'Charles Bridge, the castle and a fairytale old town.',
          rating: 4.8, reviews: 540),
      Destination('Lisbon', 'Portugal', 'Cities',
          '${_assets}Lisbon.jpg', 900,
          description: 'Yellow trams, hilltop views and pastel de nata.',
          rating: 4.7, reviews: 470),
      Destination('Vienna', 'Austria', 'Historical',
          '${_assets}Vienna.jpg', 1100,
          description: 'Palaces, coffee houses and classical music.',
          rating: 4.7, reviews: 430),
      Destination('Seoul', 'South Korea', 'Cities',
          '${_assets}Seoul.jpg', 1300,
          description: 'Royal palaces, street food and K-pop culture.',
          rating: 4.7, reviews: 490),
      Destination('Singapore', 'Singapore', 'Cities',
          '${_assets}Singapore.jpg', 1400,
          description: 'Marina Bay, hawker food and futuristic gardens.',
          rating: 4.8, reviews: 620),
      Destination('Sydney', 'Australia', 'Cities',
          '${_assets}Sydney.jpg', 2000,
          description: 'The Opera House, the Harbour Bridge and Bondi Beach.',
          rating: 4.7, reviews: 510),
      Destination('Rio de Janeiro', 'Brazil', 'Beaches',
          '${_assets}Rio de Janeiro.jpg', 1500,
          description: 'Copacabana, Sugarloaf Mountain and Christ the Redeemer.',
          rating: 4.6, reviews: 440),
      Destination('Grand Canyon', 'USA', 'Mountains',
          '${_assets}Grand Canyon.jpg', 1300,
          description: 'Huge red canyons carved by the Colorado River.',
          rating: 4.9, reviews: 680),
      Destination('Maui', 'USA', 'Beaches',
          '${_assets}Maui.jpg', 1900,
          description: 'Volcano sunrises, whale watching and golden beaches.',
          rating: 4.8, reviews: 290),
      Destination('Cappadocia', 'Turkey', 'Mountains',
          '${_assets}Cappadocia.jpg', 900,
          description: 'Hot air balloons over fairy chimneys and cave hotels.',
          rating: 4.9, reviews: 450),
      Destination('Dahab', 'Egypt', 'Beaches',
          '${_assets}Dahab.jpg', 400,
          description: 'The Blue Hole, coral reefs and Sinai mountains.',
          rating: 4.7, reviews: 260),
      Destination('Aswan', 'Egypt', 'Historical',
          '${_assets}Aswan.jpg', 450,
          description: 'Felucca rides on the Nile and Philae Temple.',
          rating: 4.8, reviews: 300),
      Destination('Bora Bora', 'French Polynesia', 'Beaches',
          '${_assets}Bora Bora.jpg', 3000,
          description: 'A turquoise lagoon around a green volcanic peak.',
          rating: 4.9, reviews: 230),
      Destination('Zanzibar', 'Tanzania', 'Beaches',
          '${_assets}Zanzibar.jpg', 1200,
          description: 'White sand beaches, spice farms and Stone Town.',
          rating: 4.7, reviews: 250),
      Destination('Lofoten Islands', 'Norway', 'Mountains',
          '${_assets}Lofoten Islands.jpg', 1700,
          description: 'Fishing villages under sharp Arctic peaks.',
          rating: 4.9, reviews: 190),
      Destination('Amalfi Coast', 'Italy', 'Beaches',
          '${_assets}Amalfi Coast.jpg', 1500,
          description: 'Colourful cliffside towns above the sea.',
          rating: 4.8, reviews: 410),
      Destination('Hallstatt', 'Austria', 'Mountains',
          '${_assets}Hallstatt.jpg', 1100,
          description: 'A lakeside village surrounded by the Alps.',
          rating: 4.8, reviews: 280),
      Destination('Patagonia', 'Chile', 'Mountains',
          '${_assets}Patagonia.jpg', 2200,
          description: 'Glaciers, granite towers and wild hiking trails.',
          rating: 4.9, reviews: 220),
      Destination('Niagara Falls', 'Canada', 'Mountains',
          '${_assets}Niagara Falls.jpg', 900,
          description: 'The thundering Horseshoe Falls and boat rides into the mist.',
          rating: 4.8, reviews: 640),
    ];

/// Built-in destinations shown on Home and Explore.
List<Destination> destinations = buildCatalog();

/// The signed-in user's bucket list (loaded from Firestore by AppData).
List<Destination> bucketList = [];

/// Categories used to filter destinations on Explore.
const destinationCategories = ['Beaches', 'Mountains', 'Cities', 'Historical'];

/// Which destination categories match each interest from Travel Preferences.
const interestCategories = <String, List<String>>{
  'Beaches': ['Beaches'],
  'Relaxation': ['Beaches'],
  'Adventure': ['Mountains'],
  'Nature': ['Mountains', 'Beaches'],
  'Culture & History': ['Historical'],
  'Photography': ['Historical', 'Mountains'],
  'Food': ['Cities'],
  'Nightlife': ['Cities'],
  'Shopping': ['Cities'],
};

/// True if [d] is one of the places the user typed, by city or country
/// (so "Egypt" matches Giza, Luxor and Cairo).
bool matchesPlace(Destination d, List<String> places) {
  for (final p in places) {
    final q = p.trim().toLowerCase();
    if (d.name.toLowerCase() == q || d.country.toLowerCase() == q) return true;
  }
  return false;
}

/// The destination to feature on Home: the first one the user said they
/// want to visit, or the first in the catalog.
Destination featuredFor(List<String> places) {
  for (final d in destinations) {
    if (matchesPlace(d, places)) return d;
  }
  return destinations[0];
}

/// Destinations for the user: places they picked first, then ones that
/// match their interests (all of them if nothing matches).
List<Destination> recommendedFor(
  List<String> interests, {
  List<String> places = const [],
  Destination? except,
}) {
  final wanted = <String>{for (final i in interests) ...?interestCategories[i]};
  final others = destinations.where((d) => d != except).toList();
  final picked = others.where((d) => matchesPlace(d, places)).toList();
  final byInterest = others
      .where((d) => wanted.contains(d.category) && !picked.contains(d))
      .toList();
  final matches = [...picked, ...byInterest];
  return matches.isEmpty ? others : matches;
}
