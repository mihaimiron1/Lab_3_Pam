import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:fitness_app/core/widgets/app_network_icon.dart';
import 'package:fitness_app/data/models/home_header.dart';
import 'package:flutter/material.dart';

class HomeHeaderView extends StatelessWidget {
  const HomeHeaderView({super.key, required this.header});

  final HomeHeader header;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                header.date,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              Text(header.greeting, style: textTheme.titleMedium),
            ],
          ),
        ),
        _NotificationBell(header: header),
      ],
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell({required this.header});

  final HomeHeader header;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.border),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          AppNetworkIcon(
            url: header.notificationIconUrl,
            fallback: Icons.notifications_none,
            color: AppColors.dark,
          ),
          if (header.hasUnreadNotifications)
            Positioned(
              top: 12,
              right: 13,
              child: Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: AppColors.alert,
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
