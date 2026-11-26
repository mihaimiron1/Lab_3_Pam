import 'package:fitness_app/data/models/home_page_data.dart';
import 'package:fitness_app/data/models/workout_filter.dart';
import 'package:fitness_app/data/models/workout_program.dart';
import 'package:fitness_app/data/models/workout_sort.dart';
import 'package:fitness_app/data/repositories/fitness_repository.dart';
import 'package:fitness_app/features/home/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState());

  final FitnessRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: HomeStatus.loading));
    try {
      final page = await _repository.fetchHomePage();
      if (isClosed) return;
      final selected = page.filters.where((filter) => filter.selected);
      _emitResults(
        state.copyWith(
          page: page,
          filterId: selected.isEmpty ? WorkoutFilter.allId : selected.first.id,
        ),
      );
    } on FitnessDataException catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(status: HomeStatus.error, errorMessage: error.message),
      );
    }
  }

  void search(String query) => _emitResults(state.copyWith(query: query));

  void selectFilter(String filterId) {
    _emitResults(state.copyWith(filterId: filterId));
  }

  void changeSort(WorkoutSort sort) {
    _emitResults(state.copyWith(sort: sort));
  }

  void toggleFavorite(String id) {
    final favorites = Set<String>.of(state.favoriteIds);
    if (!favorites.add(id)) favorites.remove(id);
    _emitResults(state.copyWith(favoriteIds: favorites));
  }

  void toggleFavoritesOnly() {
    _emitResults(state.copyWith(favoritesOnly: !state.favoritesOnly));
  }

  void clearCriteria() {
    _emitResults(
      state.copyWith(
        query: '',
        filterId: WorkoutFilter.allId,
        favoritesOnly: false,
      ),
    );
  }

  void _emitResults(HomeState next) {
    final page = next.page;
    if (page == null) return;
    final workouts = _visibleWorkouts(page, next);
    emit(
      next.copyWith(
        status: workouts.isEmpty ? HomeStatus.empty : HomeStatus.success,
        visibleWorkouts: workouts,
      ),
    );
  }

  List<WorkoutProgram> _visibleWorkouts(HomePageData page, HomeState criteria) {
    final query = criteria.query.trim().toLowerCase();
    final filter = page.filters.firstWhere(
      (filter) => filter.id == criteria.filterId,
      orElse: () => WorkoutFilter.all,
    );
    final workouts = page.workouts.where((workout) {
      return filter.matches(workout) &&
          workout.title.toLowerCase().contains(query) &&
          (!criteria.favoritesOnly || criteria.isFavorite(workout.id));
    }).toList();
    if (criteria.sort != WorkoutSort.recommended) {
      workouts.sort(criteria.sort.compare);
    }
    return workouts;
  }
}
