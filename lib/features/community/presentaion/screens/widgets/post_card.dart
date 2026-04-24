import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test123/features/community/data/model/community_post_model.dart';
import 'package:test123/features/community/presentaion/cubit/community_cubit.dart';
import 'package:test123/features/community/presentaion/screens/CommunityPostDetailsScreen.dart';
import 'package:test123/features/community/presentaion/screens/widgets/showAddPostDialog.dart';
import 'package:test123/features/community/presentaion/screens/widgets/vote_box.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});
  final CommunityPostModel post;

  @override
  Widget build(BuildContext context) {
    final currentUser = context.read<CommunityCubit>().getCurrentUser();
    final isMyPost = currentUser?.uid == post.userId;
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => CommunityPostDetailsScreen(post: post),
        ),
      ),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        elevation: 3,
        margin: const EdgeInsets.only(bottom: 20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with username and delete button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.green[200],
                        child: Text(
                          post.userName.isNotEmpty
                              ? post.userName[0].toUpperCase()
                              : 'U',
                          style: const TextStyle(color: Colors.green),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.userName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            _formatDate(post.timestamp),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  if (isMyPost)
                    PopupMenuButton<String>(
                      onSelected: (value) async {
                        if (value == 'delete') {
                          final confirmed = await PostDialogs.showDelete(context);
                          if (confirmed) {
                            // ignore: use_build_context_synchronously
                            context.read<CommunityCubit>().deletePost(post.id);
                          }
                        } else if (value == 'edit') {
                          PostDialogs.showEdit(context, post);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'edit',
                          child: Text('Edit Post'),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Text(
                            'Delete Post',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 12),
              // Image
              if (post.imageUrl != null && post.imageUrl!.isNotEmpty)
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green[200],
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: _getImageProvider(post.imageUrl!),
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              else
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.green[200],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.local_florist,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              // Description
              Text(
                post.description,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 12),
              // Vote buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  VoteBox(
                    post: post,
                    voteKey: "poisonous",
                    color: Colors.red,
                    isVoted: post.userVotes['poisonous'] == true,
                  ),
                  VoteBox(
                    post: post,
                    voteKey: "notPoisonous",
                    color: Colors.green,
                    isVoted: post.userVotes['notPoisonous'] == true,
                  ),
                  VoteBox(
                    post: post,
                    voteKey: "allergic",
                    color: Colors.orange,
                    isVoted: post.userVotes['allergic'] == true,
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

// Helper function to get the appropriate ImageProvider
ImageProvider _getImageProvider(String url) {
  if (url.startsWith('http://') || url.startsWith('https://')) {
    return NetworkImage(url);
  } else if (url.startsWith('file://')) {
    return FileImage(File(url.replaceFirst('file://', '')));
  } else if (url.startsWith('/data/')) {
    // If the path is without file:// prefix
    return FileImage(File(url));
  } else {
    // Unknown URL type - return a placeholder image
    return const AssetImage('assets/placeholder.png');
  }
}

String _formatDate(DateTime date) {
  final now = DateTime.now();
  final difference = now.difference(date);

  if (difference.inDays > 7) {
    return '${date.day}/${date.month}/${date.year}';
  } else if (difference.inDays > 0) {
    return '${difference.inDays} day${difference.inDays > 1 ? 's' : ''} ago';
  } else if (difference.inHours > 0) {
    return '${difference.inHours} hour${difference.inHours > 1 ? 's' : ''} ago';
  } else if (difference.inMinutes > 0) {
    return '${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''} ago';
  } else {
    return 'Just now';
  }
}