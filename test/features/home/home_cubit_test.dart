import 'package:bloc_test/bloc_test.dart';
import 'package:fitness_app/data/models/workout_sort.dart';
import 'package:fitness_app/features/home/cubit/home_cubit.dart';
import 'package:fitness_app/features/home/cubit/home_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_asset_bundle.dart';

void main() {
  Future<HomeCubit> loadedCubit() async {
    final cubit = HomeCubit(repositoryWith(realJson));
    addTearDown(cubit.close);
    await cubit.load();
    return cubit;
  }

  List<String> titles(HomeCubit cubit) {
    return cubit.state.visibleWorkouts.map((item) => item.title).toList();
  }

  blocTest<HomeCubit, HomeState>(
    'load emits Loading then Success',
    build: () => HomeCubit(repositoryWith(realJson)),
    act: (cubit) => cubit.load(),
    expect: () => [
      isA<HomeState>().having((s) => s.status, 'status', HomeStatus.loading),
      isA<HomeState>()
          .having((s) => s.status, 'status', HomeStatus.success)
          .having((s) => s.visibleWorkouts.length, 'workouts', 3),
    ],
  );

  blocTest<HomeCubit, HomeState>(
    'load emits Loading then Error when the data cannot be read',
    build: () => HomeCubit(repositoryWith('{ not json')),
    act: (cubit) => cubit.load(),
    expect: () => [
      isA<HomeState>().having((s) => s.status, 'status', HomeStatus.loading),
      isA<HomeState>()
          .having((s) => s.status, 'status', HomeStatus.error)
          .having((s) => s.errorMessage, 'message', isNotNull),
    ],
  );

  test('load emits Empty when the JSON has no workouts', () async {
    final json = realJson.replaceFirst(
      RegExp(r'"items": \[[\s\S]*?\]\s*\}\s*\},', multiLine: true),
      '"items": [] } },',
    );
    final cubit = HomeCubit(repositoryWith(json));
    addTearDown(cubit.close);

    await cubit.load();

    expect(cubit.state.status, HomeStatus.empty);
    expect(cubit.state.hasActiveCriteria, isFalse);
  });

  test('search ignores case and surrounding spaces', () async {
    final cubit = await loadedCubit();

    cubit.search('  CARDIO ');
    expect(titles(cubit), ['Cardio Training']);

    cubit.search('zumba');
    expect(cubit.state.status, HomeStatus.empty);
    expect(cubit.state.visibleWorkouts, isEmpty);

    cubit.search('');
    expect(cubit.state.status, HomeStatus.success);
    expect(titles(cubit), hasLength(3));
  });

  test('filter keeps matching titles and can end up empty', () async {
    final cubit = await loadedCubit();

    cubit.selectFilter('yoga');
    expect(titles(cubit), ['Yoga']);

    cubit.selectFilter('boxing');
    expect(cubit.state.status, HomeStatus.empty);

    cubit.selectFilter('all');
    expect(titles(cubit), hasLength(3));
  });

  test('sort orders the list and Recommended restores the JSON order', () async {
    final cubit = await loadedCubit();
    const jsonOrder = ['Yoga', 'Arm Strengthening', 'Cardio Training'];
    expect(titles(cubit), jsonOrder);

    cubit.changeSort(WorkoutSort.titleAsc);
    expect(titles(cubit), ['Arm Strengthening', 'Cardio Training', 'Yoga']);

    cubit.changeSort(WorkoutSort.titleDesc);
    expect(titles(cubit), ['Yoga', 'Cardio Training', 'Arm Strengthening']);

    cubit.changeSort(WorkoutSort.caloriesDesc);
    expect(titles(cubit), ['Cardio Training', 'Arm Strengthening', 'Yoga']);

    cubit.changeSort(WorkoutSort.durationAsc);
    expect(titles(cubit), ['Cardio Training', 'Arm Strengthening', 'Yoga']);

    cubit.changeSort(WorkoutSort.recommended);
    expect(titles(cubit), jsonOrder);
  });

  test('favorites can be toggled and listed on their own', () async {
    final cubit = await loadedCubit();

    cubit.toggleFavoritesOnly();
    expect(cubit.state.status, HomeStatus.empty);

    cubit.toggleFavorite('wp002');
    expect(cubit.state.isFavorite('wp002'), isTrue);
    expect(titles(cubit), ['Arm Strengthening']);

    cubit.toggleFavorite('wp002');
    expect(cubit.state.isFavorite('wp002'), isFalse);
    expect(cubit.state.status, HomeStatus.empty);
  });

  test('criteria combine, and clearCriteria keeps the sort', () async {
    final cubit = await loadedCubit();

    cubit.changeSort(WorkoutSort.titleDesc);
    cubit.selectFilter('cardio');
    cubit.search('yoga');
    expect(cubit.state.status, HomeStatus.empty);
    expect(cubit.state.hasActiveCriteria, isTrue);

    cubit.clearCriteria();
    expect(cubit.state.hasActiveCriteria, isFalse);
    expect(cubit.state.sort, WorkoutSort.titleDesc);
    expect(titles(cubit), ['Yoga', 'Cardio Training', 'Arm Strengthening']);
  });
}
