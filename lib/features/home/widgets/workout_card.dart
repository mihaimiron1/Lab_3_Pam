import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:fitness_app/core/widgets/app_network_icon.dart';
import 'package:fitness_app/core/widgets/app_network_image.dart';
import 'package:fitness_app/data/models/workout_program.dart';
import 'package:flutter/material.dart';

class WorkoutCard extends StatelessWidget {
  const WorkoutCard({
    super.key,
    required this.program,
    required this.isFavorite,
    required this.onTap,
    required this.onFavoriteToggle,
  });

  final WorkoutProgram program;
  final bool isFavorite;
  final VoidCallback onTap;
  final VoidCallback onFavoriteToggle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppNetworkImage(url: program.imageUrl),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x00101115), Color(0xCC101115)],
                stops: [0.35, 1],
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  program.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      _MetaItem(
                        iconUrl: program.caloriesIconUrl,
                        fallback: Icons.local_fire_department_outlined,
                        label: '${program.calories} kcl',
                      ),
                      const SizedBox(width: 10),
                      _MetaItem(
                        iconUrl: program.durationIconUrl,
                        fallback: Icons.schedule,
                        label: '${program.durationMinutes} min',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(onTap: onTap),
          ),
          Positioned(
            top: 8,
            left: 8,
            child: IconButton(
              tooltip: isFavorite
                  ? 'Remove from favorites'
                  : 'Add to favorites',
              onPressed: onFavoriteToggle,
              iconSize: 16,
              style: IconButton.styleFrom(
                backgroundColor: Colors.black38,
                minimumSize: const Size.square(28),
                padding: EdgeInsets.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              icon: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                color: isFavorite ? AppColors.alert : Colors.white,
              ),
            ),
          ),
          if (program.isPro)
            Positioned(top: 12, right: 12, child: _ProBadge(program: program)),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({
    required this.iconUrl,
    required this.fallback,
    required this.label,
  });

  final String iconUrl;
  final IconData fallback;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppNetworkIcon(
          url: iconUrl,
          fallback: fallback,
          color: Colors.white,
          size: 12,
        ),
        const SizedBox(width: 3),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}

class _ProBadge extends StatelessWidget {
  const _ProBadge({required this.program});

  final WorkoutProgram program;

  @override
  Widget build(BuildContext context) {
    final iconUrl = program.proIconUrl;
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (iconUrl != null) ...[
            AppNetworkIcon(
              url: iconUrl,
              fallback: Icons.workspace_premium_outlined,
              color: AppColors.primary,
              size: 12,
            ),
            const SizedBox(width: 3),
          ],
          Text(
            'Pro',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
