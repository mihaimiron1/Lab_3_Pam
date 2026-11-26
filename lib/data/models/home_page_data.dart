import 'package:equatable/equatable.dart';
import 'package:fitness_app/data/models/featured_plan.dart';
import 'package:fitness_app/data/models/home_header.dart';
import 'package:fitness_app/data/models/todays_challenge.dart';
import 'package:fitness_app/data/models/workout_filter.dart';
import 'package:fitness_app/data/models/workout_program.dart';

class HomePageData extends Equatable {
  const HomePageData({
    required this.header,
    required this.todaysChallenge,
    required this.featuredPlans,
    required this.filters,
    required this.workouts,
  });

  factory HomePageData.fromJson(Map<String, dynamic> json) {
    final programs = json['workoutPrograms'] as Map<String, dynamic>;
    return HomePageData(
      header: HomeHeader.fromJson(json['header'] as Map<String, dynamic>),
      todaysChallenge: TodaysChallenge.fromJson(
        json['todaysChallenge'] as Map<String, dynamic>,
      ),
      featuredPlans: (json['featuredPlans'] as List<dynamic>)
          .map((item) => FeaturedPlan.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      filters: (programs['filters'] as List<dynamic>)
          .map((item) => WorkoutFilter.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
      workouts: (programs['items'] as List<dynamic>)
          .map((item) => WorkoutProgram.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
    );
  }

  final HomeHeader header;
  final TodaysChallenge todaysChallenge;
  final List<FeaturedPlan> featuredPlans;
  final List<WorkoutFilter> filters;
  final List<WorkoutProgram> workouts;

  @override
  List<Object?> get props => [
    header,
    todaysChallenge,
    featuredPlans,
    filters,
    workouts,
  ];
}
