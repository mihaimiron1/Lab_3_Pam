import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:fitness_app/core/widgets/primary_button.dart';
import 'package:fitness_app/data/models/gym_details_page_data.dart';
import 'package:flutter/material.dart';

class ReserveBar extends StatelessWidget {
  const ReserveBar({
    super.key,
    required this.page,
    required this.reserved,
    required this.onReserve,
  });

  final GymDetailsPageData page;
  final bool reserved;
  final VoidCallback onReserve;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final secondaryStyle = textTheme.bodyLarge?.copyWith(
      color: AppColors.textSecondary,
    );
    final pricing = page.gym.pricing;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total', style: secondaryStyle),
                  const SizedBox(height: 4),
                  Text.rich(
                    TextSpan(
                      text: pricing.priceLabel,
                      style: textTheme.titleMedium,
                      children: [
                        TextSpan(
                          text: ' ${pricing.periodLabel}',
                          style: secondaryStyle,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            PrimaryButton(
              label: reserved ? 'Reserved' : page.reserveLabel,
              onPressed: reserved || !page.reserveEnabled ? null : onReserve,
              width: 155,
              height: 52,
              textStyle: textTheme.labelLarge?.copyWith(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
