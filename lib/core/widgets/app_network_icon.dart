import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// SVG icon loaded from a JSON url, with a Material icon if the request fails.
class AppNetworkIcon extends StatelessWidget {
  const AppNetworkIcon({
    super.key,
    required this.url,
    required this.fallback,
    required this.color,
    this.size = 24,
  });

  final String url;
  final IconData fallback;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.network(
      url,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      placeholderBuilder: (context) => SizedBox.square(dimension: size),
      errorBuilder: (context, error, stackTrace) {
        return Icon(fallback, size: size, color: color);
      },
    );
  }
}
