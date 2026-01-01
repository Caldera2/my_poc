import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:my_poc/core/theme/colors.dart';

class UserAvatar extends StatelessWidget {
  final String? avatarUrl;
  final double radius;
  final bool showOnlineStatus;
  final bool isOnline;

  const UserAvatar({
    super.key,
    this.avatarUrl,
    this.radius = 24,
    this.showOnlineStatus = false,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: radius,
          backgroundColor: AppColors.lightGrey,
          backgroundImage: avatarUrl != null && avatarUrl!.isNotEmpty
              ? CachedNetworkImageProvider(avatarUrl!)
              : null,
          child: avatarUrl == null || avatarUrl!.isEmpty
              ? Text(
                  'U', // First letter fallback or use username[0]
                  style: TextStyle(fontSize: radius, color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
                )
              : null,
        ),
        if (showOnlineStatus)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: radius / 2.5,
              height: radius / 2.5,
              decoration: BoxDecoration(
                color: isOnline ? Colors.green : Colors.grey,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
      ],
    );
  }
}