import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:fitness_app/core/widgets/app_network_icon.dart';
import 'package:fitness_app/core/widgets/app_network_image.dart';
import 'package:fitness_app/data/models/gym_details_page_data.dart';
import 'package:fitness_app/features/home/cubit/home_cubit.dart';
import 'package:fitness_app/features/home/cubit/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GymHero extends StatelessWidget {
  const GymHero({super.key, required this.page});

  final GymDetailsPageData page;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top + 16;
    return SizedBox(
      height: 350,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppNetworkImage(url: page.gym.heroImageUrl),
          Positioned(
            top: top,
            left: 24,
            child: IconButton(
              tooltip: 'Back',
              onPressed: () => Navigator.of(context).maybePop(),
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.25),
                fixedSize: const Size.square(48),
              ),
              icon: AppNetworkIcon(
                url: page.backIconUrl,
                fallback: Icons.arrow_back,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            top: top,
            right: 12,
            child: _FavoriteMenu(page: page),
          ),
        ],
      ),
    );
  }
}

class _FavoriteMenu extends StatelessWidget {
  const _FavoriteMenu({required this.page});

  final GymDetailsPageData page;

  @override
  Widget build(BuildContext context) {
    final gymId = page.gym.id;
    return BlocSelector<HomeCubit, HomeState, bool>(
      selector: (state) => state.isFavorite(gymId),
      builder: (context, isFavorite) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isFavorite)
            const Icon(Icons.favorite, color: AppColors.alert, size: 24),
          PopupMenuButton<void>(
            tooltip: 'More options',
            iconSize: 24,
            icon: AppNetworkIcon(
              url: page.moreIconUrl,
              fallback: Icons.more_vert,
              color: Colors.white,
            ),
            itemBuilder: (menuContext) => [
              PopupMenuItem(
                onTap: () => context.read<HomeCubit>().toggleFavorite(gymId),
                child: Text(
                  isFavorite ? 'Remove from favorites' : 'Add to favorites',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
