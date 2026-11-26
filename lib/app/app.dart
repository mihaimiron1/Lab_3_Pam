import 'package:fitness_app/core/theme/app_theme.dart';
import 'package:fitness_app/data/repositories/fitness_repository.dart';
import 'package:fitness_app/features/home/cubit/home_cubit.dart';
import 'package:fitness_app/features/home/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key, required this.repository});

  final FitnessRepository repository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repository,
      child: BlocProvider(
        create: (context) => HomeCubit(repository)..load(),
        child: MaterialApp(
          title: 'Fitness App',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          home: const HomeScreen(),
        ),
      ),
    );
  }
}
