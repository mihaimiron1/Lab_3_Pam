import 'package:equatable/equatable.dart';

class FeaturedPlan extends Equatable {
  const FeaturedPlan({
    required this.id,
    required this.title,
    required this.duration,
    required this.frequency,
    required this.actionLabel,
    required this.imageUrl,
    required this.frequencyIconUrl,
  });

  factory FeaturedPlan.fromJson(Map<String, dynamic> json) {
    final metaIcons = json['metaIcons'] as Map<String, dynamic>;
    return FeaturedPlan(
      id: json['id'] as String,
      title: json['title'] as String,
      duration: json['duration'] as String,
      frequency: json['frequency'] as String,
      actionLabel: json['actionLabel'] as String,
      imageUrl: json['imageUrl'] as String,
      frequencyIconUrl: metaIcons['frequencyIconUrl'] as String,
    );
  }

  final String id;
  final String title;
  final String duration;
  final String frequency;
  final String actionLabel;
  final String imageUrl;
  final String frequencyIconUrl;

  @override
  List<Object?> get props => [
    id,
    title,
    duration,
    frequency,
    actionLabel,
    imageUrl,
    frequencyIconUrl,
  ];
}
