import 'package:fitness_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Network image with a neutral placeholder while loading or on failure.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        return progress == null ? child : const _Placeholder();
      },
      errorBuilder: (context, error, stackTrace) {
        return const _Placeholder(icon: Icons.image_not_supported_outlined);
      },
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({this.icon});

  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.darkTrack,
      child: icon == null
          ? const SizedBox.expand()
          : Center(child: Icon(icon, color: AppColors.textHint)),
    );
  }
}
