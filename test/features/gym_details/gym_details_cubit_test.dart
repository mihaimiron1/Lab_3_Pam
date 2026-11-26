import 'package:bloc_test/bloc_test.dart';
import 'package:fitness_app/features/gym_details/cubit/gym_details_cubit.dart';
import 'package:fitness_app/features/gym_details/cubit/gym_details_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/fake_asset_bundle.dart';

void main() {
  blocTest<GymDetailsCubit, GymDetailsState>(
    'load emits Loading then Success',
    build: () => GymDetailsCubit(repositoryWith(realJson)),
    act: (cubit) => cubit.load(),
    expect: () => [
      isA<GymDetailsState>().having(
        (s) => s.status,
        'status',
        GymDetailsStatus.loading,
      ),
      isA<GymDetailsState>()
          .having((s) => s.status, 'status', GymDetailsStatus.success)
          .having((s) => s.page?.gym.id, 'gym', 'gym001')
          .having((s) => s.descriptionExpanded, 'expanded', isFalse),
    ],
  );

  blocTest<GymDetailsCubit, GymDetailsState>(
    'load emits Error when the asset is missing',
    build: () => GymDetailsCubit(repositoryWith(null)),
    act: (cubit) => cubit.load(),
    skip: 1,
    expect: () => [
      isA<GymDetailsState>().having(
        (s) => s.status,
        'status',
        GymDetailsStatus.error,
      ),
    ],
  );

  test('description toggles and reserve is one-way', () async {
    final cubit = GymDetailsCubit(repositoryWith(realJson));
    addTearDown(cubit.close);
    await cubit.load();

    cubit.toggleDescription();
    expect(cubit.state.descriptionExpanded, isTrue);
    cubit.toggleDescription();
    expect(cubit.state.descriptionExpanded, isFalse);

    cubit.reserve();
    expect(cubit.state.reserved, isTrue);
  });

  test('reserve does nothing before the data is loaded', () async {
    final cubit = GymDetailsCubit(repositoryWith(realJson));
    addTearDown(cubit.close);

    cubit.reserve();

    expect(cubit.state.reserved, isFalse);
  });
}
