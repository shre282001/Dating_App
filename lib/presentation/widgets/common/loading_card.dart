import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/theme/app_theme.dart';

class LoadingCard extends StatelessWidget {
  const LoadingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Shimmer.fromColors(
          baseColor: AppColors.shimmerBase,
          highlightColor: AppColors.shimmerHighlight,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _shimmerBox(width: 90, height: 26, radius: 13),
                          const SizedBox(width: 8),
                          _shimmerBox(width: 90, height: 26, radius: 13),
                          const SizedBox(width: 8),
                          _shimmerBox(width: 90, height: 26, radius: 13),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _shimmerBox(width: 180, height: 30, radius: 8),
                      const SizedBox(height: 8),
                      _shimmerBox(width: 140, height: 16, radius: 6),
                      const SizedBox(height: 6),
                      _shimmerBox(width: 160, height: 16, radius: 6),
                      const SizedBox(height: 6),
                      _shimmerBox(width: 120, height: 16, radius: 6),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _shimmerBox({required double width, required double height, required double radius}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
