import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:fitness_app/features/home/cubit/home_cubit.dart';
import 'package:fitness_app/features/home/cubit/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkoutSearchField extends StatefulWidget {
  const WorkoutSearchField({super.key});

  @override
  State<WorkoutSearchField> createState() => _WorkoutSearchFieldState();
}

class _WorkoutSearchFieldState extends State<WorkoutSearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: context.read<HomeCubit>().state.query,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: AppColors.border),
    );
    // The query can also change from outside this field, for example when the
    // Empty state clears the criteria or from the other screen with this field.
    return BlocConsumer<HomeCubit, HomeState>(
      listenWhen: (previous, current) => previous.query != current.query,
      listener: (context, state) {
        if (_controller.text != state.query) _controller.text = state.query;
      },
      buildWhen: (previous, current) {
        return previous.query.isEmpty != current.query.isEmpty;
      },
      builder: (context, state) {
        final cubit = context.read<HomeCubit>();
        return SizedBox(
          height: 44,
          child: TextField(
            controller: _controller,
            onChanged: cubit.search,
            style: textTheme.bodyLarge,
            textInputAction: TextInputAction.search,
            // Keeps the results below this field visible above the keyboard.
            scrollPadding: const EdgeInsets.only(bottom: 260),
            decoration: InputDecoration(
              hintText: 'Search workouts',
              hintStyle: textTheme.bodyLarge?.copyWith(
                color: AppColors.textHint,
              ),
              prefixIcon: const Icon(
                Icons.search,
                size: 20,
                color: AppColors.textHint,
              ),
              suffixIcon: state.query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close, size: 18),
                      color: AppColors.textHint,
                      onPressed: () => cubit.search(''),
                    ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              border: border,
              enabledBorder: border,
              focusedBorder: border.copyWith(
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
        );
      },
    );
  }
}
