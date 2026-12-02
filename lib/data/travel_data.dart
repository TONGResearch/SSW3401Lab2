class Ticket {
  const Ticket({
    required this.fromCode,
    required this.fromCity,
    required this.toCode,
    required this.toCity,
    required this.duration,
    required this.date,
    required this.departureTime,
    required this.number,
    required this.passenger,
    required this.seat,
  });

  final String fromCode;
  final String fromCity;
  final String toCode;
  final String toCity;
  final String duration;
  final String date;
  final String departureTime;
  final int number;
  final String passenger;
  final String seat;
}

class Hotel {
  const Hotel({
    required this.name,
    required this.city,
    required this.price,
    required this.image,
    required this.rating,
    required this.description,
  });

  final String name;
  final String city;
  final int price;
  final String image;
  final double rating;
  final String description;
}

const tickets = <Ticket>[
  Ticket(
    fromCode: 'NYC', fromCity: 'New York', toCode: 'LDN', toCity: 'London',
    duration: '8H 30M', date: '1 MAY', departureTime: '08:00 AM',
    number: 23, passenger: 'Alex Morgan', seat: '12A',
  ),
  Ticket(
    fromCode: 'LDN', fromCity: 'London', toCode: 'PAR', toCity: 'Paris',
    duration: '1H 15M', date: '10 MAY', departureTime: '10:30 AM',
    number: 45, passenger: 'Alex Morgan', seat: '07C',
  ),
  Ticket(
    fromCode: 'PAR', fromCity: 'Paris', toCode: 'ROM', toCity: 'Rome',
    duration: '2H 05M', date: '25 JUN', departureTime: '02:15 PM',
    number: 12, passenger: 'Alex Morgan', seat: '18F',
  ),
];

const hotels = <Hotel>[
  Hotel(
    name: 'Open Space', city: 'London', price: 25,
    image: 'assets/images/hotel_city.png', rating: 4.8,
    description: 'A welcoming city stay near cafés, museums and the river. Enjoy quiet rooms and an easy walk to the centre.',
  ),
  Hotel(
    name: 'Global Will', city: 'Alps', price: 40,
    image: 'assets/images/hotel_mountain.png', rating: 4.9,
    description: 'A peaceful mountain retreat with lake views, fresh air and comfortable spaces for a relaxing break.',
  ),
  Hotel(
    name: 'Best City Pool', city: 'Dubai', price: 68,
    image: 'assets/images/hotel_pool.png', rating: 4.7,
    description: 'A bright poolside escape with modern rooms, sunny terraces and plenty of space to unwind.',
  ),
];
