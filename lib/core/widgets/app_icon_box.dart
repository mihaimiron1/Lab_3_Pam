import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Square outlined icon, used as the visual part of small toolbar buttons.
class AppIconBox extends StatelessWidget {
  const AppIconBox({super.key, required this.icon, this.active = false});

  final IconData icon;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: active ? AppColors.primary : Colors.white,
        border: Border.all(
          color: active ? AppColors.primary : AppColors.border,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        icon,
        size: 20,
        color: active ? Colors.white : AppColors.textSecondary,
      ),
    );
  }
}
