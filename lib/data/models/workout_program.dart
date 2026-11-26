import 'package:equatable/equatable.dart';

class WorkoutProgram extends Equatable {
  const WorkoutProgram({
    required this.id,
    required this.title,
    required this.calories,
    required this.durationMinutes,
    required this.isPro,
    required this.imageUrl,
    required this.caloriesIconUrl,
    required this.durationIconUrl,
    this.proIconUrl,
  });

  factory WorkoutProgram.fromJson(Map<String, dynamic> json) {
    final icons = json['icons'] as Map<String, dynamic>;
    return WorkoutProgram(
      id: json['id'] as String,
      title: json['title'] as String,
      calories: json['calories'] as int,
      durationMinutes: json['durationMinutes'] as int,
      isPro: json['isPro'] as bool,
      imageUrl: json['imageUrl'] as String,
      caloriesIconUrl: icons['caloriesIconUrl'] as String,
      durationIconUrl: icons['durationIconUrl'] as String,
      proIconUrl: icons['proIconUrl'] as String?,
    );
  }

  final String id;
  final String title;
  final int calories;
  final int durationMinutes;
  final bool isPro;
  final String imageUrl;
  final String caloriesIconUrl;
  final String durationIconUrl;
  final String? proIconUrl;

  @override
  List<Object?> get props => [
    id,
    title,
    calories,
    durationMinutes,
    isPro,
    imageUrl,
    caloriesIconUrl,
    durationIconUrl,
    proIconUrl,
  ];
}
