import 'package:equatable/equatable.dart';

class TodaysChallenge extends Equatable {
  const TodaysChallenge({
    required this.title,
    required this.activity,
    required this.completed,
    required this.total,
    required this.progress,
  });

  factory TodaysChallenge.fromJson(Map<String, dynamic> json) {
    return TodaysChallenge(
      title: json['title'] as String,
      activity: json['activity'] as String,
      completed: json['completed'] as int,
      total: json['total'] as int,
      progress: (json['progress'] as num).toDouble(),
    );
  }

  final String title;
  final String activity;
  final int completed;
  final int total;
  final double progress;

  @override
  List<Object?> get props => [title, activity, completed, total, progress];
}
