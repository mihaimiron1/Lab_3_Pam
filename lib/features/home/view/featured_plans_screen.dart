import 'package:fitness_app/data/models/featured_plan.dart';
import 'package:fitness_app/features/gym_details/view/gym_details_screen.dart';
import 'package:fitness_app/features/home/cubit/home_cubit.dart';
import 'package:fitness_app/features/home/widgets/featured_plan_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeaturedPlansScreen extends StatelessWidget {
  const FeaturedPlansScreen({super.key});

  static Route<void> route() {
    return MaterialPageRoute(builder: (context) => const FeaturedPlansScreen());
  }

  @override
  Widget build(BuildContext context) {
    final plans = context.select<HomeCubit, List<FeaturedPlan>>(
      (cubit) => cubit.state.page?.featuredPlans ?? const [],
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Featured Plan')),
      body: ListView.separated(
        padding: const EdgeInsets.all(24),
        itemCount: plans.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) => SizedBox(
          height: 143,
          child: FeaturedPlanCard(
            plan: plans[index],
            onStart: () {
              Navigator.of(context).push(GymDetailsScreen.route());
            },
          ),
        ),
      ),
    );
  }
}
