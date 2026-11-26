import 'package:fitness_app/features/home/cubit/home_cubit.dart';
import 'package:fitness_app/features/home/cubit/home_state.dart';
import 'package:fitness_app/features/home/widgets/workout_programs_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WorkoutProgramsScreen extends StatelessWidget {
  const WorkoutProgramsScreen({super.key});

  static Route<void> route() {
    return MaterialPageRoute(
      builder: (context) => const WorkoutProgramsScreen(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Workout Programs')),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) => SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: WorkoutProgramsBody(state: state),
        ),
      ),
    );
  }
}
