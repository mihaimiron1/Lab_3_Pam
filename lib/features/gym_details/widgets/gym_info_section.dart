import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:fitness_app/core/widgets/app_network_icon.dart';
import 'package:fitness_app/data/models/gym.dart';
import 'package:fitness_app/data/models/gym_details_page_data.dart';
import 'package:fitness_app/features/gym_details/cubit/gym_details_cubit.dart';
import 'package:fitness_app/features/gym_details/cubit/gym_details_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GymInfoSection extends StatelessWidget {
  const GymInfoSection({super.key, required this.page});

  final GymDetailsPageData page;

  @override
  Widget build(BuildContext context) {
    final gym = page.gym;
    final textTheme = Theme.of(context).textTheme;
    final secondaryStyle = textTheme.bodyMedium?.copyWith(
      color: AppColors.textSecondary,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              AppNetworkIcon(
                url: page.ratingIconUrl,
                fallback: Icons.star,
                color: AppColors.star,
                size: 18,
              ),
              const SizedBox(width: 6),
              Text('${gym.rating}', style: textTheme.labelLarge),
              const SizedBox(width: 2),
              Text('(${gym.reviewCountLabel} reviews)', style: secondaryStyle),
            ],
          ),
          const SizedBox(height: 8),
          Text(gym.name, style: textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(gym.location, style: secondaryStyle),
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.border),
          const SizedBox(height: 16),
          _GymDescription(text: gym.description, style: secondaryStyle),
          const SizedBox(height: 16),
          Text('Amenities', style: textTheme.titleMedium),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              mainAxisExtent: 52,
            ),
            itemCount: gym.amenities.length,
            itemBuilder: (context, index) {
              return _AmenityTile(amenity: gym.amenities[index]);
            },
          ),
        ],
      ),
    );
  }
}

class _GymDescription extends StatelessWidget {
  const _GymDescription({required this.text, required this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<GymDetailsCubit, GymDetailsState, bool>(
      selector: (state) => state.descriptionExpanded,
      builder: (context, expanded) {
        return Text.rich(
          TextSpan(
            text: expanded ? text.replaceFirst(RegExp(r'\.{3}$'), '') : text,
            style: style,
            children: [
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: GestureDetector(
                  onTap: context.read<GymDetailsCubit>().toggleDescription,
                  child: Text(
                    expanded ? ' Read less' : ' Read more',
                    style: style?.copyWith(color: AppColors.primary),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AmenityTile extends StatelessWidget {
  const _AmenityTile({required this.amenity});

  final Amenity amenity;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          AppNetworkIcon(
            url: amenity.iconUrl,
            fallback: Icons.check_circle_outline,
            color: AppColors.textHint,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              amenity.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: AppColors.textHint),
            ),
          ),
        ],
      ),
    );
  }
}
