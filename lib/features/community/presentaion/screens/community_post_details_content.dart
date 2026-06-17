import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plantidentifier/core/core.dart';
import 'package:plantidentifier/features/community/data/model/comment_model.dart';
import 'package:plantidentifier/features/community/data/model/community_post_model.dart';
import 'package:plantidentifier/features/community/presentaion/cubit/community_cubit.dart';
import 'package:plantidentifier/features/community/presentaion/cubit/community_state.dart';
import 'package:plantidentifier/features/community/presentaion/screens/community_post_details_widgets.dart';

class CommunityPostDetailsContent extends StatefulWidget {
  final CommunityPostModel post;

  const CommunityPostDetailsContent({super.key, required this.post});

  @override
  State<CommunityPostDetailsContent> createState() =>
      _CommunityPostDetailsContentState();
}

class _CommunityPostDetailsContentState
    extends State<CommunityPostDetailsContent> {
  late final CommunityCubit cubit;
  final TextEditingController commentController = TextEditingController();
  List<CommentModel> comments = [];
  bool isLoadingComments = true;

  @override
  void initState() {
    super.initState();
    cubit = context.read<CommunityCubit>();
    _loadComments();
  }

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  Future<void> _loadComments() async {
    setState(() => isLoadingComments = true);
    final loadedComments = await cubit.loadComments(widget.post.id);
    if (!mounted) return;

    setState(() {
      comments = loadedComments;
      isLoadingComments = false;
    });
  }

  Future<void> _runCubitAction(
    Future<void> Function() action,
    String successMessage,
  ) async {
    try {
      await action();
      if (!mounted) return;
      showSuccessSnackBar(context, successMessage);
    } catch (e) {
      if (!mounted) return;
      showErrorSnackBar(context, 'Error: ${e.toString()}');
    }
  }

  String _currentUserName() {
    final user = cubit.getCurrentUser();
    if (user == null) return 'User';
    return user.displayName?.isNotEmpty == true
        ? user.displayName!
        : user.email?.split('@').first ?? 'User';
  }

  String _userLetter() {
    final user = cubit.getCurrentUser();
    if (user == null) return 'U';
    if (user.displayName?.isNotEmpty == true) {
      return user.displayName![0].toUpperCase();
    }
    if (user.email?.isNotEmpty == true) {
      return user.email![0].toUpperCase();
    }
    return 'U';
  }

  Future<void> _addComment() async {
    final text = commentController.text.trim();
    if (text.isEmpty) return;

    final user = cubit.getCurrentUser();
    if (user == null) {
      showWarningSnackBar(context, 'Please login to add comments');
      return;
    }

    final comment = CommentModel(
      id: '',
      postId: widget.post.id,
      userId: user.uid,
      userName: _currentUserName(),
      text: text,
      timestamp: DateTime.now(),
    );

    await _runCubitAction(() async {
      await cubit.addComment(comment);
      commentController.clear();
      await _loadComments();
    }, 'Comment added');
  }

  Future<void> _deleteComment(String commentId) async {
    if (!await _showConfirmationDialog(
      title: 'Delete Comment',
      content: 'Are you sure you want to delete this comment?',
    ))
      return;

    await _runCubitAction(() async {
      await cubit.deleteComment(commentId);
      await _loadComments();
    }, 'Comment deleted');
  }

  Future<void> _editComment(String commentId, String oldText) async {
    final editController = TextEditingController(text: oldText);
    final newText = await showDialog<String>(
      context: context,
      builder:
          (context) => AlertDialog(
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
                onPressed:
                    () => Navigator.pop(context, editController.text.trim()),
                child: const Text('Save'),
              ),
            ],
          ),
    );

    if (newText == null || newText.isEmpty || newText == oldText) return;

    await _runCubitAction(() async {
      await cubit.updateComment(commentId, newText);
      await _loadComments();
    }, 'Comment updated');
  }

  Future<bool> _showConfirmationDialog({
    required String title,
    required String content,
  }) async {
    return (await showDialog<bool>(
          context: context,
          builder:
              (context) => AlertDialog(
                title: Text(title),
                content: Text(content),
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
        )) ??
        false;
  }

  Future<void> _showEditDialog() async {
    final descController = TextEditingController(text: widget.post.description);
    final imageController = TextEditingController(
      text: widget.post.imageUrl ?? '',
    );

    final shouldUpdate = await showDialog<bool>(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Edit Post'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: descController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Description',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: imageController,
                    decoration: const InputDecoration(
                      hintText: 'Image URL (optional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[700],
                ),
                child: const Text('Update'),
              ),
            ],
          ),
    );

    if (shouldUpdate != true) return;

    final updates = <String, dynamic>{};
    final newDescription = descController.text.trim();
    final newImageUrl =
        imageController.text.trim().isEmpty
            ? null
            : imageController.text.trim();

    if (newDescription != widget.post.description) {
      updates['description'] = newDescription;
    }
    if (newImageUrl != widget.post.imageUrl) {
      updates['imageUrl'] = newImageUrl;
    }

    if (updates.isEmpty) return;

    await _runCubitAction(() async {
      await cubit.updatePost(widget.post.id, updates);
      await cubit.loadPosts();
    }, 'Post updated');
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final currentUser = cubit.getCurrentUser();
    final isMyPost = currentUser?.uid == post.userId;

    return BlocListener<CommunityCubit, CommunityState>(
      listener: (context, state) {
        if (state is CommunityError) {
          showErrorSnackBar(context, state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Plant Details'),
          backgroundColor: Colors.green[700],
          actions: [
            if (isMyPost)
              PopupMenuButton<String>(
                onSelected: (value) async {
                  if (value == 'edit') {
                    await _showEditDialog();
                  } else if (value == 'delete' &&
                      await _showConfirmationDialog(
                        title: 'Delete Post',
                        content:
                            'Are you sure you want to delete this post? This will also delete all comments.',
                      )) {
                    await _runCubitAction(() async {
                      await cubit.deletePost(post.id);
                      if (mounted) Navigator.pop(context);
                    }, 'Post deleted');
                  }
                },
                itemBuilder:
                    (context) => [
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
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (post.imageUrl != null && post.imageUrl!.isNotEmpty)
                buildPostImage(post.imageUrl!)
              else
                buildPlaceholderImage(),
              const SizedBox(height: 16),
              buildUserInfo(post),
              const SizedBox(height: 16),
              Text(
                post.description,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 25),
              buildCommentHeader(comments.length),
              const SizedBox(height: 12),
              if (isLoadingComments)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (comments.isEmpty)
                buildEmptyComments()
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: comments.length,
                  itemBuilder: (context, index) {
                    final comment = comments[index];
                    final isMyComment = currentUser?.uid == comment.userId;
                    return buildCommentTile(
                      comment,
                      isMyComment,
                      () => _editComment(comment.id, comment.text),
                      () => _deleteComment(comment.id),
                    );
                  },
                ),
              const SizedBox(height: 210),
              buildAddCommentBox(commentController, _userLetter(), _addComment),
            ],
          ),
        ),
      ),
    );
  }
}

