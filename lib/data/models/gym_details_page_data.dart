import 'package:equatable/equatable.dart';
import 'package:fitness_app/data/models/gym.dart';

class GymDetailsPageData extends Equatable {
  const GymDetailsPageData({
    required this.gym,
    required this.backIconUrl,
    required this.moreIconUrl,
    required this.ratingIconUrl,
    required this.reserveLabel,
    required this.reserveEnabled,
  });

  factory GymDetailsPageData.fromJson(Map<String, dynamic> json) {
    final actions = json['actions'] as Map<String, dynamic>;
    final reserve = actions['reserve'] as Map<String, dynamic>;
    return GymDetailsPageData(
      gym: Gym.fromJson(json['gym'] as Map<String, dynamic>),
      backIconUrl: actions['backIconUrl'] as String,
      moreIconUrl: actions['moreIconUrl'] as String,
      ratingIconUrl: actions['ratingIconUrl'] as String,
      reserveLabel: reserve['label'] as String,
      reserveEnabled: reserve['enabled'] as bool,
    );
  }

  final Gym gym;
  final String backIconUrl;
  final String moreIconUrl;
  final String ratingIconUrl;
  final String reserveLabel;
  final bool reserveEnabled;

  @override
  List<Object?> get props => [
    gym,
    backIconUrl,
    moreIconUrl,
    ratingIconUrl,
    reserveLabel,
    reserveEnabled,
  ];
}
