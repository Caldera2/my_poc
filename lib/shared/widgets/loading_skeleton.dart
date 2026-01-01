import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:my_poc/core/theme/colors.dart';

class LoadingSkeleton extends StatelessWidget {
  final double? width;
  final double height;
  final BorderRadius? borderRadius;

  const LoadingSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
        ),
      ),
    );
  }
}

class PostSkeleton extends StatelessWidget {
  const PostSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LoadingSkeleton(width: 50, height: 50, borderRadius: BorderRadius.all(Radius.circular(25))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LoadingSkeleton(width: 150, height: 16, borderRadius: BorderRadius.circular(4)),
                const SizedBox(height: 8),
                LoadingSkeleton(height: 14, borderRadius: BorderRadius.circular(4)),
                const SizedBox(height: 4),
                LoadingSkeleton(height: 14, borderRadius: BorderRadius.circular(4)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    LoadingSkeleton(width: 60, height: 30, borderRadius: BorderRadius.circular(15)),
                    const SizedBox(width: 12),
                    LoadingSkeleton(width: 60, height: 30, borderRadius: BorderRadius.circular(15)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}