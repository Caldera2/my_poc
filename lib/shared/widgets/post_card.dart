import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_poc/core/theme/colors.dart';
import 'package:my_poc/shared/widgets/code_snippet_widget.dart';
import 'package:my_poc/shared/widgets/reaction_button.dart';
import 'package:my_poc/shared/widgets/user_avatar.dart';

class PostCard extends StatelessWidget {
  final String postId;
  final String userId;
  final String username;
  final String? avatarUrl;
  final String timeAgo;
  final String content;
  final String? codeSnippet;
  final String? imageUrl;
  final int likes;
  final int comments;
  final bool isLiked;

  const PostCard({
    super.key,
    required this.postId,
    required this.userId,
    required this.username,
    this.avatarUrl,
    required this.timeAgo,
    required this.content,
    this.codeSnippet,
    this.imageUrl,
    this.likes = 0,
    this.comments = 0,
    this.isLiked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => context.push('/post/$postId'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // User Header
              Row(
                children: [
                  UserAvatar(avatarUrl: avatarUrl, radius: 22),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(username, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(timeAgo, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                  IconButton(icon: const Icon(Icons.more_horiz), onPressed: () {}),
                ],
              ),
              const SizedBox(height: 16),

              // Post Content
              Text(content, style: const TextStyle(fontSize: 15, height: 1.5)),

              // Code Snippet (if exists)
              if (codeSnippet != null && codeSnippet!.isNotEmpty) ...[
                const SizedBox(height: 12),
                CodeSnippetWidget(code: codeSnippet!, language: 'dart'),
              ],

              // Post Image (if exists)
              if (imageUrl != null && imageUrl!.isNotEmpty) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl!,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      height: 200,
                      color: Colors.grey[200],
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 16),

              // Reactions Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ReactionButton(
                    icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    label: 'Like',
                    count: likes,
                    onTap: () {
                      // TODO: Toggle like via Riverpod/Firestore
                    },
                  ),
                  ReactionButton(
                    icon: Icons.comment_outlined,
                    label: 'Comment',
                    count: comments,
                    onTap: () => context.push('/post/$postId'),
                  ),
                  ReactionButton(
                    icon: Icons.share_outlined,
                    label: 'Share',
                    count: 0,
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}