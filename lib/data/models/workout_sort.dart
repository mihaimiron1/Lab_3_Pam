import 'package:fitness_app/data/models/workout_program.dart';

enum WorkoutSort {
  recommended('Recommended'),
  titleAsc('Name (A-Z)'),
  titleDesc('Name (Z-A)'),
  caloriesDesc('Most calories'),
  durationAsc('Shortest first');

  const WorkoutSort(this.label);

  final String label;

  /// Ties fall back to the title so the order stays predictable.
  int compare(WorkoutProgram a, WorkoutProgram b) {
    final byTitle = a.title.toLowerCase().compareTo(b.title.toLowerCase());
    final primary = switch (this) {
      WorkoutSort.recommended => 0,
      WorkoutSort.titleAsc => byTitle,
      WorkoutSort.titleDesc => -byTitle,
      WorkoutSort.caloriesDesc => b.calories.compareTo(a.calories),
      WorkoutSort.durationAsc => a.durationMinutes.compareTo(b.durationMinutes),
    };
    return primary != 0 ? primary : byTitle;
  }
}
