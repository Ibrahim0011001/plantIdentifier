import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:plantidentifier/features/community/data/model/community_post_model.dart';

import 'package:plantidentifier/features/community/presentaion/cubit/community_cubit.dart';

import 'package:plantidentifier/features/community/presentaion/screens/CommunityPostDetailsScreen.dart';

import 'package:plantidentifier/core/widgets/showAddPostDialog.dart';

import 'package:plantidentifier/features/community/presentaion/screens/widgets/vote_box.dart';

class CommunityPostCard extends StatelessWidget {
  const CommunityPostCard({super.key, required this.post});

  final CommunityPostModel post;

  @override
  Widget build(BuildContext context) {
    final currentUser = context.read<CommunityCubit>().getCurrentUser();

    final isMyPost = currentUser?.uid == post.userId;

    return InkWell(
      onTap:
          () => Navigator.of(context).push(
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
                            PostDialogs.formatDate(post.timestamp),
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
                          final confirmed = await PostDialogs.showDelete(
                            context,
                          );

                          if (confirmed) {
                            context.read<CommunityCubit>().deletePost(post.id);
                          }
                        }
                      },

                      itemBuilder:
                          (context) => [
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
                      image: NetworkImage(post.imageUrl!),
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              else
                Container(
                  height: 240,

                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.green[200],

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: const Center(
                    child: Icon(
                      Icons.local_florist,
                      size: 100,
                      color: Colors.white,
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              // Description
              Text(
                post.description,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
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

