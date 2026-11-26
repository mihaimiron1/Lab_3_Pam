import 'package:fitness_app/core/widgets/state_views.dart';
import 'package:fitness_app/data/models/gym_details_page_data.dart';
import 'package:fitness_app/data/repositories/fitness_repository.dart';
import 'package:fitness_app/features/gym_details/cubit/gym_details_cubit.dart';
import 'package:fitness_app/features/gym_details/cubit/gym_details_state.dart';
import 'package:fitness_app/features/gym_details/widgets/gym_hero.dart';
import 'package:fitness_app/features/gym_details/widgets/gym_info_section.dart';
import 'package:fitness_app/features/gym_details/widgets/reserve_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GymDetailsScreen extends StatelessWidget {
  const GymDetailsScreen({super.key});

  static Route<void> route() {
    return MaterialPageRoute(
      builder: (context) => BlocProvider(
        create: (context) =>
            GymDetailsCubit(context.read<FitnessRepository>())..load(),
        child: const GymDetailsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GymDetailsCubit, GymDetailsState>(
      listenWhen: (previous, current) => !previous.reserved && current.reserved,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Reservation confirmed at ${state.page?.gym.name}'),
          ),
        );
      },
      builder: (context, state) => switch (state.status) {
        GymDetailsStatus.loading => Scaffold(
          appBar: AppBar(),
          body: const LoadingView(),
        ),
        GymDetailsStatus.error => Scaffold(
          appBar: AppBar(),
          body: StateMessage(
            icon: Icons.error_outline,
            title: 'Something went wrong',
            message: 'We could not load the gym details.',
            actionLabel: 'Try again',
            onAction: context.read<GymDetailsCubit>().load,
          ),
        ),
        GymDetailsStatus.success => _GymDetailsContent(
          page: state.page!,
          reserved: state.reserved,
        ),
      },
    );
  }
}

class _GymDetailsContent extends StatelessWidget {
  const _GymDetailsContent({required this.page, required this.reserved});

  final GymDetailsPageData page;
  final bool reserved;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GymHero(page: page),
              GymInfoSection(page: page),
            ],
          ),
        ),
        bottomNavigationBar: ReserveBar(
          page: page,
          reserved: reserved,
          onReserve: context.read<GymDetailsCubit>().reserve,
        ),
      ),
    );
  }
}
