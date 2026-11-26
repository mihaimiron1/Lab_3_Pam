import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:fitness_app/core/widgets/app_network_icon.dart';
import 'package:fitness_app/core/widgets/app_network_image.dart';
import 'package:fitness_app/core/widgets/primary_button.dart';
import 'package:fitness_app/data/models/featured_plan.dart';
import 'package:flutter/material.dart';

class FeaturedPlanCard extends StatelessWidget {
  const FeaturedPlanCard({
    super.key,
    required this.plan,
    required this.onStart,
  });

  final FeaturedPlan plan;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final metaStyle = textTheme.bodySmall?.copyWith(color: Colors.white);
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          AppNetworkImage(url: plan.imageUrl),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.dark, Color(0x00101115)],
                stops: [0.25, 1],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  plan.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    AppNetworkIcon(
                      url: plan.frequencyIconUrl,
                      fallback: Icons.fitness_center,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(plan.duration, style: metaStyle),
                    Text('  •  ', style: metaStyle),
                    Text(plan.frequency, style: metaStyle),
                  ],
                ),
                const Spacer(),
                PrimaryButton(
                  label: plan.actionLabel,
                  onPressed: onStart,
                  width: 88,
                  height: 32,
                  radius: 8,
                  textStyle: textTheme.labelMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
