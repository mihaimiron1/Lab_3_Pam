import 'package:equatable/equatable.dart';

class Amenity extends Equatable {
  const Amenity({required this.id, required this.name, required this.iconUrl});

  factory Amenity.fromJson(Map<String, dynamic> json) {
    return Amenity(
      id: json['id'] as String,
      name: json['name'] as String,
      iconUrl: json['iconUrl'] as String,
    );
  }

  final String id;
  final String name;
  final String iconUrl;

  @override
  List<Object?> get props => [id, name, iconUrl];
}

class Pricing extends Equatable {
  const Pricing({required this.period, required this.formatted});

  factory Pricing.fromJson(Map<String, dynamic> json) {
    return Pricing(
      period: json['period'] as String,
      formatted: json['formatted'] as String,
    );
  }

  final String period;

  /// Full price text from the JSON, for example "$69.00 /week".
  final String formatted;

  String get priceLabel => formatted.split(' ').first;
  String get periodLabel => '/$period';

  @override
  List<Object?> get props => [period, formatted];
}

class Gym extends Equatable {
  const Gym({
    required this.id,
    required this.name,
    required this.location,
    required this.heroImageUrl,
    required this.rating,
    required this.reviewCount,
    required this.description,
    required this.descriptionExpanded,
    required this.amenities,
    required this.pricing,
  });

  factory Gym.fromJson(Map<String, dynamic> json) {
    return Gym(
      id: json['id'] as String,
      name: json['name'] as String,
      location: json['location'] as String,
      heroImageUrl: json['heroImageUrl'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      description: json['description'] as String,
      descriptionExpanded: json['descriptionExpanded'] as bool,
      amenities: (json['amenities'] as List<dynamic>)
          .map((item) => Amenity.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      pricing: Pricing.fromJson(json['pricing'] as Map<String, dynamic>),
    );
  }

  final String id;
  final String name;
  final String location;
  final String heroImageUrl;
  final double rating;
  final int reviewCount;
  final String description;
  final bool descriptionExpanded;
  final List<Amenity> amenities;
  final Pricing pricing;

  /// Review count with thousands separators, for example "1,232".
  String get reviewCountLabel => reviewCount.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+$)'),
    (_) => ',',
  );

  @override
  List<Object?> get props => [
    id,
    name,
    location,
    heroImageUrl,
    rating,
    reviewCount,
    description,
    descriptionExpanded,
    amenities,
    pricing,
  ];
}
