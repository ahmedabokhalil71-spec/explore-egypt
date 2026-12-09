import 'package:explore_egypt/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class ExploreEgyptHeaderImage extends StatelessWidget {
  const ExploreEgyptHeaderImage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.36,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1568322445389-f64ac2515020?q=80&w=1000&auto=format&fit=crop',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.surface,
              child: const Center(
                child: Icon(
                  Icons.temple_hindu,
                  color: AppColors.primary,
                  size: 48,
                ),
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.background,
                  AppColors.background.withValues(alpha: 0.15),
                  Colors.transparent,
                  AppColors.background.withValues(alpha: 0.25),
                  AppColors.background,
                ],
                stops: const [0.0, 0.18, 0.5, 0.82, 1.0],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
