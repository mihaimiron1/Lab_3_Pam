import 'package:equatable/equatable.dart';
import 'package:fitness_app/data/models/home_page_data.dart';
import 'package:fitness_app/data/models/workout_filter.dart';
import 'package:fitness_app/data/models/workout_program.dart';
import 'package:fitness_app/data/models/workout_sort.dart';

enum HomeStatus { loading, success, empty, error }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.loading,
    this.page,
    this.visibleWorkouts = const [],
    this.query = '',
    this.filterId = WorkoutFilter.allId,
    this.sort = WorkoutSort.recommended,
    this.favoriteIds = const {},
    this.favoritesOnly = false,
    this.errorMessage,
  });

  final HomeStatus status;
  final HomePageData? page;

  /// Workouts left after applying search, filter, favorites and sort.
  final List<WorkoutProgram> visibleWorkouts;
  final String query;
  final String filterId;
  final WorkoutSort sort;
  final Set<String> favoriteIds;
  final bool favoritesOnly;
  final String? errorMessage;

  bool get hasActiveCriteria {
    return query.trim().isNotEmpty ||
        filterId != WorkoutFilter.allId ||
        favoritesOnly;
  }

  bool isFavorite(String id) => favoriteIds.contains(id);

  /// [errorMessage] is cleared unless it is passed again.
  HomeState copyWith({
    HomeStatus? status,
    HomePageData? page,
    List<WorkoutProgram>? visibleWorkouts,
    String? query,
    String? filterId,
    WorkoutSort? sort,
    Set<String>? favoriteIds,
    bool? favoritesOnly,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      page: page ?? this.page,
      visibleWorkouts: visibleWorkouts ?? this.visibleWorkouts,
      query: query ?? this.query,
      filterId: filterId ?? this.filterId,
      sort: sort ?? this.sort,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      favoritesOnly: favoritesOnly ?? this.favoritesOnly,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    page,
    visibleWorkouts,
    query,
    filterId,
    sort,
    favoriteIds,
    favoritesOnly,
    errorMessage,
  ];
}
