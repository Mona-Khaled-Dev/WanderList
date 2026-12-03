class Destination {
  String name, country, category, image;
  int price;
  bool visited = false;

  // Extra details shown on the details screen
  String description = '', notes = '';

  // This trip's budget
  double estimated = 0, flights = 0, hotel = 0, transport = 0, food = 0;

  Destination(this.name, this.country, this.category, this.image, this.price) {
    estimated = price.toDouble();
  }

  double spent() => flights + hotel + transport + food;
  double remaining() => estimated - spent();
}

const _img = 'https://images.unsplash.com/photo-';

List<Destination> destinations = [
  Destination('Santorini', 'Greece', 'Beaches', '${_img}157007' '7188670-e3a8d69ac5ff?w=1200', 1200),
  Destination('Bali', 'Indonesia', 'Beaches', '${_img}153799' '6194471-e657df975ab4?w=1200', 900),
  Destination('Swiss Alps', 'Switzerland', 'Mountains', '${_img}153012' '2037265-a5f1f91d3b99?w=1200', 1500),
  Destination('Tokyo', 'Japan', 'Cities', '${_img}154095' '9733332-eab4deabeeaf?w=1200', 1400),
  Destination('Rome', 'Italy', 'Historical', '${_img}155283' '2230-c0197dd311b5?w=1200', 1000),
  Destination('Paris', 'France', 'Cities', '${_img}150260' '2898657-3e91760cbb34?w=1200', 1100),
  Destination('Giza Pyramids', 'Egypt', 'Historical', '${_img}153965' '0116574-8efeb43e2750?w=1200', 600),
];

List<Destination> bucketList = [destinations[5], destinations[6]];

// TODO: replace with the interests from Travel Preferences (screen D)
List<String> userInterests = ['Beaches', 'Historical'];