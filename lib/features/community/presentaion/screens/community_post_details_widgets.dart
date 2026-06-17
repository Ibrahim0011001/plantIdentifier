
import 'package:flutter/material.dart';
import 'package:plantidentifier/core/widgets/showAddPostDialog.dart';
import 'package:plantidentifier/features/community/data/model/comment_model.dart';
import 'package:plantidentifier/features/community/data/model/community_post_model.dart';

Widget buildPostImage(String url) {
  return Container(
    height: 180,
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.green[200],
      borderRadius: BorderRadius.circular(12),
   image: DecorationImage(
  image: NetworkImage(url),
  fit: BoxFit.cover,
),  
    ),
  );
}

Widget buildPlaceholderImage() {
  return Container(
    height: 240,
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.green[200],
      borderRadius: BorderRadius.circular(18),
    ),
    child: const Center(
      child: Icon(Icons.local_florist, size: 100, color: Colors.white),
    ),
  );
}

Widget buildUserInfo(CommunityPostModel post) {
  return Row(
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
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Text(
              PostDialogs.formatDate(post.timestamp),
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    ],
  );
}

Widget buildCommentHeader(int commentCount) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      const Text(
        'Comments',
        style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      ),
      Text('$commentCount comments', style: const TextStyle(fontSize: 14)),
    ],
  );
}

Widget buildEmptyComments() {
  return Container(
    padding: const EdgeInsets.all(20),
    alignment: Alignment.center,
    child: Column(
      children: [
        Icon(Icons.comment, size: 48, color: Colors.grey[400]),
        const SizedBox(height: 8),
        Text('No comments yet', style: TextStyle(color: Colors.grey[600])),
        Text(
          'Be the first to comment!',
          style: TextStyle(color: Colors.grey[500], fontSize: 12),
        ),
      ],
    ),
  );
}

Widget buildCommentTile(
  CommentModel comment,
  bool isMyComment,
  VoidCallback onEdit,
  VoidCallback onDelete,
) {
  return Container(
    padding: const EdgeInsets.all(12),
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              radius: 14,
              child: Text(
                comment.userName[0].toUpperCase(),
                style: const TextStyle(fontSize: 12),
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
                    PostDialogs.formatDate(comment.timestamp),
                    style: const TextStyle(fontSize: 10),
                  ),
                ],
              ),
            ),
            if (isMyComment)
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    onEdit();
                  } else if (value == 'delete') {
                    onDelete();
                  }
                },
                itemBuilder:
                    (context) => [
                      const PopupMenuItem(value: 'edit', child: Text('Edit')),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text(
                          'Delete',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(comment.text, style: const TextStyle(fontSize: 14)),
      ],
    ),
  );
}

Widget buildAddCommentBox(
  TextEditingController controller,
  String userLetter,
  VoidCallback onSend,
) {
  return Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 4,
          offset: const Offset(0, 2),
        ),
      ],
    ),
    child: Row(
      children: [
        CircleAvatar(radius: 20, child: Text(userLetter)),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Write a comment...',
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
            onSubmitted: (_) => onSend(),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: onSend,
          icon: const Icon(Icons.send),
          color: Colors.green[700],
        ),
      ],
    ),
  );
}



