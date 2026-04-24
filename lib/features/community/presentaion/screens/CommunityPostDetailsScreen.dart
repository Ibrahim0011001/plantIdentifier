// ignore: file_names
// ignore_for_file: use_build_context_synchronously

/*import 'package:flutter/material.dart';

class CommunityPostDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> post;

  const CommunityPostDetailsScreen({super.key, required this.post});

  @override
  State<CommunityPostDetailsScreen> createState() =>
      _CommunityPostDetailsScreenState();
}

class _CommunityPostDetailsScreenState
    extends State<CommunityPostDetailsScreen> {
  String? selectedVote;
  List<String> comments = [];
  final TextEditingController commentController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: const Text("Plant Details"),
        backgroundColor: Colors.green[700],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // DEFAULT IMAGE
            Container(
              height: 240,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.green[200],
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Center(
                child: Icon(Icons.local_florist, size: 100, color: Colors.white),
              ),
            ),

            const SizedBox(height: 16),

            Text(
              post["description"],
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),

            Text(
              "Posted by: ${post["userName"]}",
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 25),

            const Text(
              "What do you think?",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _voteButton("Poisonous", Colors.red),
            _voteButton("Not Poisonous", Colors.green),
            _voteButton("Allergic", Colors.orange),

            const SizedBox(height: 25),

            const Text(
              "Comments",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            ...comments.map((c) => Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(c),
                )),

            const SizedBox(height: 10),

            TextField(
              controller: commentController,
              decoration: InputDecoration(
                hintText: "Add a comment...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                shape:
                    RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                if (commentController.text.trim().isNotEmpty) {
                  setState(() {
                    comments.add(commentController.text.trim());
                  });
                  commentController.clear();
                }
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }

 Widget _voteButton(String label, Color color) {
  final isSelected = selectedVote == label;

  return Container(
    margin: const EdgeInsets.only(bottom: 10),
    width: 160, // نفس العرض
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        fixedSize: const Size(double.infinity, 55), // نفس الارتفاع
        backgroundColor: isSelected ? color : Colors.white,
        foregroundColor: isSelected ? Colors.white : color,
        side: BorderSide(color: color, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onPressed: () {
        setState(() {
          selectedVote = label;
        });
      },
      child: Text(
        label,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
  );
}

}*/
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test123/features/community/data/model/community_post_model.dart';
import 'package:test123/features/community/data/model/comment_model.dart';
import 'package:test123/features/community/presentaion/cubit/community_cubit.dart';

class CommunityPostDetailsScreen extends StatefulWidget {
  final CommunityPostModel post;

  const CommunityPostDetailsScreen({super.key, required this.post});

  @override
  State<CommunityPostDetailsScreen> createState() =>
      _CommunityPostDetailsScreenState();
}

class _CommunityPostDetailsScreenState
    extends State<CommunityPostDetailsScreen> {
  String? selectedVote;
  List<CommentModel> comments = [];
  final TextEditingController commentController = TextEditingController();
  bool isVoting = false;
  bool isLoadingComments = true;

  @override
  void initState() {
    super.initState();
    _checkCurrentVote();
    _loadComments();
  }

  void _checkCurrentVote() {
    final post = widget.post;
    if (post.userVotes['poisonous'] == true) {
      selectedVote = "Poisonous";
    } else if (post.userVotes['notPoisonous'] == true) {
      selectedVote = "Not Poisonous";
    } else if (post.userVotes['allergic'] == true) {
      selectedVote = "Allergic";
    }
  }

  Future<void> _loadComments() async {
    setState(() {
      isLoadingComments = true;
    });
    
    final loadedComments = await context.read<CommunityCubit>().loadComments(widget.post.id);
    
    setState(() {
      comments = loadedComments;
      isLoadingComments = false;
    });
  }


  Future<void> _addComment() async {
    if (commentController.text.trim().isEmpty) return;
    
    final currentUser = context.read<CommunityCubit>().getCurrentUser();
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please login to add comments'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final newComment = CommentModel(
      id: '',
      postId: widget.post.id,
      userId: currentUser.uid,
      userName: currentUser.displayName ?? 
                currentUser.email?.split('@').first ?? 
                'User',
      text: commentController.text.trim(),
      timestamp: DateTime.now(),
    );

    try {
      await context.read<CommunityCubit>().addComment(newComment);
      commentController.clear();
      await _loadComments(); // إعادة تحميل التعليقات
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Comment added'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error adding comment: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _deleteComment(String commentId) async {
    final confirmed = await _showDeleteCommentDialog();
    if (!confirmed) return;

    try {
      await context.read<CommunityCubit>().deleteComment(commentId);
      await _loadComments();
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Comment deleted'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error deleting comment: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _editComment(String commentId, String oldText) async {
    final TextEditingController editController = TextEditingController(text: oldText);
    
    final newText = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Comment'),
        content: TextField(
          controller: editController,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Edit your comment',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, editController.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (newText != null && newText.isNotEmpty && newText != oldText) {
      try {
        await context.read<CommunityCubit>().updateComment(commentId, newText);
        await _loadComments();
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Comment updated'),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error updating comment: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final currentUser = context.read<CommunityCubit>().getCurrentUser();
    final isMyPost = currentUser?.uid == post.userId;

    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(
        title: const Text("Plant Details"),
        backgroundColor: Colors.green[700],
        actions: [
          if (isMyPost)
            PopupMenuButton<String>(
              onSelected: (value) async {
                if (value == 'edit') {
                  _showEditDialog(context);
                } else if (value == 'delete') {
                  final confirmed = await _showDeletePostDialog();
                  if (confirmed) {
                    await context.read<CommunityCubit>().deletePost(post.id);
                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  }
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            if (post.imageUrl != null && post.imageUrl!.isNotEmpty)
              Container(
                height: 240,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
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
                  child: Icon(Icons.local_florist, size: 100, color: Colors.white),
                ),
              ),

            const SizedBox(height: 16),

            // USER INFO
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.userName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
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
                ),
              ],
            ),

            const SizedBox(height: 16),

            // DESCRIPTION
            Text(
              post.description,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            
            const SizedBox(height: 25),

           /* // VOTING SECTION
            const Text(
              "What do you think?",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            _voteButton(
              label: "Poisonous",
              color: Colors.red,
              voteKey: "poisonous",
              count: post.votes['poisonous'] ?? 0,
            ),
            const SizedBox(height: 10),
            _voteButton(
              label: "Not Poisonous",
              color: Colors.green,
              voteKey: "notPoisonous",
              count: post.votes['notPoisonous'] ?? 0,
            ),
            const SizedBox(height: 10),
            _voteButton(
              label: "Allergic",
              color: Colors.orange,
              voteKey: "allergic",
              count: post.votes['allergic'] ?? 0,
            ),

            const SizedBox(height: 25),
*/
            // COMMENTS SECTION
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Comments",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${comments.length} comments',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // COMMENTS LIST
            if (isLoadingComments)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (comments.isEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Icon(Icons.comment, size: 48, color: Colors.grey[400]),
                    const SizedBox(height: 8),
                    Text(
                      'No comments yet',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    Text(
                      'Be the first to comment!',
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              )
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: comments.length,
                itemBuilder: (context, index) {
                  final comment = comments[index];
                  final isMyComment = currentUser?.uid == comment.userId;
                  
                  return Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: Colors.green[200],
                              child: Text(
                                comment.userName[0].toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.green,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    comment.userName,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  Text(
                                    _formatDate(comment.timestamp),
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.grey[500],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isMyComment)
                              PopupMenuButton<String>(
                                onSelected: (value) {
                                  if (value == 'edit') {
                                    _editComment(comment.id, comment.text);
                                  } else if (value == 'delete') {
                                    _deleteComment(comment.id);
                                  }
                                },
                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Text('Edit'),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Text('Delete', style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          comment.text,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  );
                },
              ),

            const SizedBox(height: 10),

            // ADD COMMENT
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.green[200],
                    child: Text(
                      currentUser?.displayName?.isNotEmpty == true
                          ? currentUser!.displayName![0].toUpperCase()
                          : (currentUser?.email?.isNotEmpty == true
                              ? currentUser!.email![0].toUpperCase()
                              : 'U'),
                      style: const TextStyle(color: Colors.green),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: commentController,
                      decoration: InputDecoration(
                        hintText: "Write a comment...",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.grey[100],
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                      ),
                      maxLines: null,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _addComment(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: _addComment,
                    icon: const Icon(Icons.send),
                    color: Colors.green[700],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  void _showEditDialog(BuildContext context) {
    final TextEditingController descController = TextEditingController(
      text: widget.post.description,
    );
    final TextEditingController imageController = TextEditingController(
      text: widget.post.imageUrl ?? '',
    );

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
              
              if (descController.text.trim() != widget.post.description) {
                updates['description'] = descController.text.trim();
              }
              
              final newImageUrl = imageController.text.trim().isEmpty 
                  ? null 
                  : imageController.text.trim();
              if (newImageUrl != widget.post.imageUrl) {
                updates['imageUrl'] = newImageUrl;
              }
              
              if (updates.isNotEmpty) {
                await context.read<CommunityCubit>().updatePost(
                  widget.post.id, 
                  updates,
                );
                if (context.mounted) {
                  Navigator.pop(context);
                  await context.read<CommunityCubit>().loadPosts();
                }
              } else {
                Navigator.pop(context);
              }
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

  Future<bool> _showDeletePostDialog() async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Post'),
        content: const Text('Are you sure you want to delete this post? This will also delete all comments.'),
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

  Future<bool> _showDeleteCommentDialog() async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Comment'),
        content: const Text('Are you sure you want to delete this comment?'),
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
}