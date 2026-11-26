import 'package:fitness_app/data/repositories/fitness_repository.dart';
import 'package:fitness_app/features/gym_details/cubit/gym_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GymDetailsCubit extends Cubit<GymDetailsState> {
  GymDetailsCubit(this._repository) : super(const GymDetailsState());

  final FitnessRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: GymDetailsStatus.loading));
    try {
      final page = await _repository.fetchGymDetails();
      // The user can leave the screen while the data is still loading.
      if (isClosed) return;
      emit(
        state.copyWith(
          status: GymDetailsStatus.success,
          page: page,
          descriptionExpanded: page.gym.descriptionExpanded,
        ),
      );
    } on FitnessDataException catch (error) {
      if (isClosed) return;
      emit(
        state.copyWith(
          status: GymDetailsStatus.error,
          errorMessage: error.message,
        ),
      );
    }
  }

  void toggleDescription() {
    emit(state.copyWith(descriptionExpanded: !state.descriptionExpanded));
  }

  void reserve() {
    if (state.page?.reserveEnabled ?? false) {
      emit(state.copyWith(reserved: true));
    }
  }
}
