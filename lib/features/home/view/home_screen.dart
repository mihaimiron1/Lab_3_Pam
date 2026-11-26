import 'package:fitness_app/core/widgets/section_header.dart';
import 'package:fitness_app/core/widgets/state_views.dart';
import 'package:fitness_app/features/gym_details/view/gym_details_screen.dart';
import 'package:fitness_app/features/home/cubit/home_cubit.dart';
import 'package:fitness_app/features/home/cubit/home_state.dart';
import 'package:fitness_app/features/home/view/featured_plans_screen.dart';
import 'package:fitness_app/features/home/view/workout_programs_screen.dart';
import 'package:fitness_app/features/home/widgets/challenge_card.dart';
import 'package:fitness_app/features/home/widgets/featured_plan_card.dart';
import 'package:fitness_app/features/home/widgets/home_header_view.dart';
import 'package:fitness_app/features/home/widgets/workout_programs_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) => switch (state.status) {
              HomeStatus.loading => const LoadingView(),
              HomeStatus.error => StateMessage(
                icon: Icons.error_outline,
                title: 'Something went wrong',
                message: 'We could not load your workouts.',
                actionLabel: 'Try again',
                onAction: context.read<HomeCubit>().load,
              ),
              HomeStatus.success ||
              HomeStatus.empty => _HomeContent(state: state),
            },
          ),
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.state});

  final HomeState state;

  @override
  Widget build(BuildContext context) {
    final page = state.page!;
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: HomeHeaderView(header: page.header),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ChallengeCard(challenge: page.todaysChallenge),
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Featured Plan',
            onSeeAll: () {
              Navigator.of(context).push(FeaturedPlansScreen.route());
            },
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 143,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: page.featuredPlans.length,
              separatorBuilder: (context, index) => const SizedBox(width: 16),
              itemBuilder: (context, index) => SizedBox(
                width: 296,
                child: FeaturedPlanCard(
                  plan: page.featuredPlans[index],
                  onStart: () {
                    Navigator.of(context).push(GymDetailsScreen.route());
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Workout Programs',
            onSeeAll: () {
              Navigator.of(context).push(WorkoutProgramsScreen.route());
            },
          ),
          const SizedBox(height: 16),
          WorkoutProgramsBody(state: state),
        ],
      ),
    );
  }
}
