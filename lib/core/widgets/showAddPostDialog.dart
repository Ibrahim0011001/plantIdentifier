import 'package:flutter/material.dart';
class PostDialogs {
  static Future<bool> showDelete(BuildContext context) async {
    return await showDialog<bool>(
          context: context,

          builder:
              (_) => AlertDialog(
                title: const Text('Delete Post'),

                content: const Text(
                  'Are you sure you want to delete this post?',
                ),

                actions: [
                  _cancelBtn(context, result: false),

                  TextButton(
                    onPressed: () => Navigator.pop(context, true),

                    style: TextButton.styleFrom(foregroundColor: Colors.red),

                    child: const Text('Delete'),
                  ),
                ],
              ),
        ) ??
        false;
  }

  ///////////////////

  static Widget _cancelBtn(BuildContext context, {dynamic result}) {
    return TextButton(
      onPressed: () => Navigator.pop(context, result),

      child: const Text("Cancel"),
    );
  }

  /// ================== DATE FORMAT ==================

  static String formatDate(DateTime date) {
    final diff = DateTime.now().difference(date);

    if (diff.inDays > 7) {
      return '${date.day}/${date.month}/${date.year}';
    } else if (diff.inDays > 0) {
      return '${diff.inDays} day${diff.inDays > 1 ? 's' : ''} ago';
    } else if (diff.inHours > 0) {
      return '${diff.inHours} hour${diff.inHours > 1 ? 's' : ''} ago';
    } else if (diff.inMinutes > 0) {
      return '${diff.inMinutes} minute${diff.inMinutes > 1 ? 's' : ''} ago';
    } else {
      return 'Just now';
    }
  }
}
