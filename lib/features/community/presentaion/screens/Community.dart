/*import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test123/features/community/data/model/community_post_model.dart';
import 'package:test123/features/community/presentaion/cubit/community_cubit.dart';
import 'package:test123/features/community/presentaion/cubit/community_state.dart';


class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => context.read<CommunityCubit>()..loadPosts(),
      child: Scaffold(
        backgroundColor: Colors.green[50],
        appBar: AppBar(
          title: const Text("Community"),
          backgroundColor: Colors.green[700],
        ),
        body: BlocBuilder<CommunityCubit, CommunityState>(
          builder: (context, state) {
            if (state is CommunityLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CommunityError) {
              return Center(child: Text(state.message));
            } else if (state is CommunityLoaded) {
              final posts = state.posts;

              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return _buildPostCard(context, post);
                },
              );
            }
            return const SizedBox();
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.green[700],
          child: const Icon(Icons.add),
          onPressed: () => _showAddPostDialog(context),
        ),
      ),
    );
  }

  Widget _buildPostCard(BuildContext context, CommunityPostModel post) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (post.imageUrl != null)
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
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.green[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(Icons.local_florist, size: 80, color: Colors.white),
                ),
              ),
            const SizedBox(height: 12),
            Text(
              post.description,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Text("Posted by: ${post.userName}", style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _voteBox(context, post, "poisonous", Colors.red),
                _voteBox(context, post, "notPoisonous", Colors.green),
                _voteBox(context, post, "allergic", Colors.orange),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _voteBox(BuildContext context, CommunityPostModel post, String key, Color color) {
    return Column(
      children: [
        Text(key[0].toUpperCase() + key.substring(1), style: TextStyle(color: color, fontSize: 12)),
        const SizedBox(height: 4),
        Text(
          post.votes[key].toString(),
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color),
        ),
        const SizedBox(height: 4),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            minimumSize: const Size(50, 30),
            padding: EdgeInsets.zero,
          ),
          onPressed: () {
            context.read<CommunityCubit>().votePost(post.id, key);
          },
          child: const Icon(Icons.add, size: 18, color: Colors.white),
        )
      ],
    );
  }

  void _showAddPostDialog(BuildContext context) {
    final TextEditingController descController = TextEditingController();
    final TextEditingController userController = TextEditingController();
    final TextEditingController imageController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add New Post"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: userController, decoration: const InputDecoration(hintText: "Your Name")),
              const SizedBox(height: 10),
              TextField(controller: descController, decoration: const InputDecoration(hintText: "Description")),
              const SizedBox(height: 10),
              TextField(controller: imageController, decoration: const InputDecoration(hintText: "Image URL (optional)")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final newPost = CommunityPostModel(
                id: "",
                userName: userController.text.trim(),
                description: descController.text.trim(),
                imageUrl: imageController.text.trim().isEmpty ? null : imageController.text.trim(),
                votes: {"poisonous": 0, "notPoisonous": 0, "allergic": 0},
                timestamp: DateTime.now(), userId: '', userVotes: {},
              );
              context.read<CommunityCubit>().createPost(newPost);
              Navigator.pop(context);
            },
            child: const Text("Add"),
          )
        ],
      ),
    );
  }
}*/
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test123/features/community/data/repo/community_repo.dart';
import 'package:test123/features/community/presentaion/cubit/community_cubit.dart';
import 'package:test123/features/community/presentaion/cubit/community_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:test123/features/community/presentaion/screens/widgets/post_card.dart';
import 'package:test123/features/community/presentaion/screens/widgets/showAddPostDialog.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = CommunityCubit(
          CommunityRepo(
            FirebaseFirestore.instance,
            FirebaseAuth.instance,
          ),
        );
        cubit.loadPosts();
        return cubit;
      },
      child: Scaffold(
        backgroundColor: Colors.green[50],
        appBar: AppBar(
          title: const Text("Community"),
          backgroundColor: Colors.green[700],
          actions: [
            // إضافة فلتر للبوستات
            BlocBuilder<CommunityCubit, CommunityState>(
              builder: (context, state) {
                return PopupMenuButton<String>(
                  icon: const Icon(Icons.filter_list),
                  onSelected: (value) {
                    context.read<CommunityCubit>().changeFilter(value);
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'all',
                      child: Text('All Posts'),
                    ),
                    const PopupMenuItem(
                      value: 'my_posts',
                      child: Text('My Posts'),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<CommunityCubit, CommunityState>(
          builder: (context, state) {
            if (state is CommunityLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CommunityError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.message),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CommunityCubit>().loadPosts();
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            } else if (state is CommunityLoaded) {
              final posts = state.posts;
              
              if (posts.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.local_florist,
                        size: 64,
                        color: Colors.green[300],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No posts yet',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Be the first to share!',
                        style: TextStyle(
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                );
              }
              
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];
                  return PostCard(post: post,);
                },
              );
            }
            return const SizedBox();
          },
        ),
        floatingActionButton: FloatingActionButton(
          heroTag: null,
          backgroundColor: Colors.green[700],
          child: const Icon(Icons.add),
          onPressed: () =>PostDialogs.showAdd (context),
        ),
      ),
    );
  }
}
/*  Widget _buildPostCard(BuildContext context, CommunityPostModel post) {
    final currentUser = context.read<CommunityCubit>().getCurrentUser();
    final isMyPost = currentUser?.uid == post.userId;
    
    return Card(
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
                        post.userName.isNotEmpty ? post.userName[0].toUpperCase() : 'U',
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
                        final confirmed = await _showDeleteDialog(context);
                        if (confirmed) {
                          context.read<CommunityCubit>().deletePost(post.id);
                        }
                      } else if (value == 'edit') {
                        _showEditPostDialog(context, post);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'edit',
                        child: Text('Edit Post'),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete Post', style: TextStyle(color: Colors.red)),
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
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.green[200],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(Icons.local_florist, size: 80, color: Colors.white),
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
                _voteBox(
                  context,
                  post,
                  "poisonous",
                  Colors.red,
                  post.userVotes['poisonous'] == true,
                ),
                _voteBox(
                  context,
                  post,
                  "notPoisonous",
                  Colors.green,
                  post.userVotes['notPoisonous'] == true,
                ),
                _voteBox(
                  context,
                  post,
                  "allergic",
                  Colors.orange,
                  post.userVotes['allergic'] == true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _voteBox(
    BuildContext context,
    CommunityPostModel post,
    String key,
    Color color,
    bool isVoted,
  ) {
    String displayText = '';
    switch (key) {
      case 'poisonous':
        displayText = '☠️ Poisonous';
        break;
      case 'notPoisonous':
        displayText = '✅ Safe';
        break;
      case 'allergic':
        displayText = '🤧 Allergic';
        break;
    }
    
    return InkWell(
      onTap: () {
        context.read<CommunityCubit>().votePost(post.id, key);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isVoted ? color.withOpacity(0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color),
        ),
        child: Column(
          children: [
            Text(
              displayText,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: isVoted ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              post.votes[key].toString(),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddPostDialog(BuildContext context) {
    final TextEditingController descController = TextEditingController();
    final TextEditingController imageController = TextEditingController();
    final currentUser = context.read<CommunityCubit>().getCurrentUser();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add New Post"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (currentUser != null)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.green[200],
                        child: Text(
                          currentUser.displayName?.isNotEmpty == true
                              ? currentUser.displayName![0].toUpperCase()
                              : 'U',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          currentUser.displayName ?? currentUser.email ?? 'User',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
              TextField(
                controller: descController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: "What's on your mind?",
                  border: OutlineInputBorder(),
                  labelText: "Description",
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: imageController,
                decoration: const InputDecoration(
                  hintText: "https://example.com/image.jpg",
                  border: OutlineInputBorder(),
                  labelText: "Image URL (optional)",
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (descController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a description')),
                );
                return;
              }
              
              if (currentUser == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please login to create a post')),
                );
                return;
              }

              final newPost = CommunityPostModel(
                id: "",
                userId: currentUser.uid,
                userName: currentUser.displayName ?? currentUser.email?.split('@').first ?? "User",
                description: descController.text.trim(),
                imageUrl: imageController.text.trim().isEmpty 
                    ? null 
                    : imageController.text.trim(),
                votes: {"poisonous": 0, "notPoisonous": 0, "allergic": 0},
                userVotes: {},
                timestamp: DateTime.now(),
              );
              
              await context.read<CommunityCubit>().createPost(newPost);
              if (context.mounted) Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[700],
            ),
            child: const Text("Add Post"),
          ),
        ],
      ),
    );
  }

  void _showEditPostDialog(BuildContext context, CommunityPostModel post) {
    final TextEditingController descController = TextEditingController(text: post.description);
    final TextEditingController imageController = TextEditingController(text: post.imageUrl ?? '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Post"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: descController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: "Description",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: imageController,
                decoration: const InputDecoration(
                  hintText: "Image URL (optional)",
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              final updates = <String, dynamic>{};
              
              if (descController.text.trim() != post.description) {
                updates['description'] = descController.text.trim();
              }
              
              final newImageUrl = imageController.text.trim().isEmpty ? null : imageController.text.trim();
              if (newImageUrl != post.imageUrl) {
                updates['imageUrl'] = newImageUrl;
              }
              
              if (updates.isNotEmpty) {
                await context.read<CommunityCubit>().updatePost(post.id, updates);
              }
              
              if (context.mounted) Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[700],
            ),
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  Future<bool> _showDeleteDialog(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Post'),
        content: const Text('Are you sure you want to delete this post?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    ) ?? false;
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
}*/