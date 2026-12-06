import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class EsportsLogo extends StatelessWidget {
  final String url;
  final double size;

  const EsportsLogo({super.key, required this.url, required this.size});

  @override
  Widget build(BuildContext context) {
    final uri = Uri.tryParse(url.trim());
    final fallback = Icon(Icons.shield_outlined,
        size: size / 2, color: AppColors.textSecondary);
    final hasLogo = uri != null &&
        uri.scheme == 'https' &&
        uri.host.isNotEmpty &&
        uri.host != 'images.unsplash.com';

    return SizedBox.square(
      dimension: size,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: ColoredBox(
          color: AppColors.surfaceElevated,
          child: hasLogo
              ? CachedNetworkImage(
                  imageUrl: uri.toString(),
                  fit: BoxFit.contain,
                  placeholder: (_, __) => fallback,
                  errorWidget: (_, __, ___) => fallback,
                )
              : fallback,
        ),
      ),
    );
  }
}
