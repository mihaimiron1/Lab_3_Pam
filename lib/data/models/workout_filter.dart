import 'package:equatable/equatable.dart';
import 'package:fitness_app/data/models/workout_program.dart';

class WorkoutFilter extends Equatable {
  const WorkoutFilter({
    required this.id,
    required this.name,
    required this.selected,
  });

  factory WorkoutFilter.fromJson(Map<String, dynamic> json) {
    return WorkoutFilter(
      id: json['id'] as String,
      name: json['name'] as String,
      selected: json['selected'] as bool,
    );
  }

  static const allId = 'all';
  static const all = WorkoutFilter(id: allId, name: 'All Type', selected: true);

  final String id;
  final String name;
  final bool selected;

  /// The JSON items have no category field, so a program belongs to a filter
  /// when its title contains the filter name.
  bool matches(WorkoutProgram program) {
    return id == allId ||
        program.title.toLowerCase().contains(name.toLowerCase());
  }

  @override
  List<Object?> get props => [id, name, selected];
}
