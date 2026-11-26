import 'package:fitness_app/core/widgets/app_icon_box.dart';
import 'package:fitness_app/core/widgets/state_views.dart';
import 'package:fitness_app/data/models/workout_sort.dart';
import 'package:fitness_app/features/gym_details/view/gym_details_screen.dart';
import 'package:fitness_app/features/home/cubit/home_cubit.dart';
import 'package:fitness_app/features/home/cubit/home_state.dart';
import 'package:fitness_app/features/home/widgets/workout_card.dart';
import 'package:fitness_app/features/home/widgets/workout_filter_chips.dart';
import 'package:fitness_app/features/home/widgets/workout_search_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Search, sort, favorites toggle, filter chips and the resulting list.
/// Used on the Home screen and on the Workout Programs screen.
class WorkoutProgramsBody extends StatelessWidget {
  const WorkoutProgramsBody({super.key, required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            children: [
              const Expanded(child: WorkoutSearchField()),
              const SizedBox(width: 8),
              PopupMenuButton<WorkoutSort>(
                tooltip: 'Sort workouts',
                initialValue: state.sort,
                onSelected: cubit.changeSort,
                itemBuilder: (context) => [
                  for (final sort in WorkoutSort.values)
                    PopupMenuItem(value: sort, child: Text(sort.label)),
                ],
                child: AppIconBox(
                  icon: Icons.swap_vert,
                  active: state.sort != WorkoutSort.recommended,
                ),
              ),
              const SizedBox(width: 8),
              Tooltip(
                message: 'Show favorites only',
                child: InkWell(
                  onTap: cubit.toggleFavoritesOnly,
                  borderRadius: BorderRadius.circular(8),
                  child: AppIconBox(
                    icon: state.favoritesOnly
                        ? Icons.favorite
                        : Icons.favorite_border,
                    active: state.favoritesOnly,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        WorkoutFilterChips(
          filters: state.page!.filters,
          selectedId: state.filterId,
          onSelected: cubit.selectFilter,
        ),
        const SizedBox(height: 16),
        if (state.status == HomeStatus.empty)
          StateMessage(
            icon: Icons.search_off,
            title: 'No workouts found',
            message: state.hasActiveCriteria
                ? 'Try another search or filter.'
                : 'There are no workout programs yet.',
            actionLabel: state.hasActiveCriteria ? 'Clear filters' : null,
            onAction: cubit.clearCriteria,
          )
        else
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              mainAxisExtent: 184,
            ),
            itemCount: state.visibleWorkouts.length,
            itemBuilder: (context, index) {
              final program = state.visibleWorkouts[index];
              return WorkoutCard(
                program: program,
                isFavorite: state.isFavorite(program.id),
                onTap: () {
                  Navigator.of(context).push(GymDetailsScreen.route());
                },
                onFavoriteToggle: () => cubit.toggleFavorite(program.id),
              );
            },
          ),
      ],
    );
  }
}
