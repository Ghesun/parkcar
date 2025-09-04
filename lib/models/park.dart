class Park {
  final String title;
  final String image;
  final String distance;
  final String price;
  final ParkType? type;
  final String? typeText;
  final double? rating;
  final int? ratingCount;

  Park({
    required this.title,
    required this.image,
    required this.distance,
    required this.price,
    this.type,
    this.typeText,
    this.rating,
    this.ratingCount,
  });
}

enum ParkType { discount, popular }

var parks = [
  Park(
    title: 'Ghaisan Park',
    image: 'assets/images/park_1.png',
    distance: '1.3km',
    price: '\$5/hr',
    type: ParkType.discount,
    typeText: 'Off 55%',
  ),
  Park(
    title: 'Masa Mart',
    image: 'assets/images/park_2.png',
    distance: '1.9km',
    price: '\$5/hr',
    type: ParkType.popular,
    typeText: 'Popular',
  ),
  Park(
    title: 'Senayan Park',
    image: 'assets/images/park_3.png',
    distance: '1.5km',
    price: '\$5/hr',
    type: ParkType.discount,
    typeText: 'Off 55%',
  ),
];

var freshlots = [
  Park(
    title: 'Senayan',
    image: 'assets/images/senayan.png',
    distance: '5.1km',
    price: '\$1/hr',
    rating: 4.0,
    ratingCount: 355,
  ),
  Park(
    title: 'Kota Baru',
    image: 'assets/images/kota_baru.png',
    distance: '5.3km',
    price: '\$1/hr',
    rating: 4.0,
    ratingCount: 355,
  ),
  Park(
    title: 'Senayan',
    image: 'assets/images/senayan2.png',
    distance: '7.4km',
    price: '\$1/hr',
    rating: 4.0,
    ratingCount: 355,
  ),
];
