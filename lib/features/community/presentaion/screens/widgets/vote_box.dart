import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plantidentifier/features/community/data/model/community_post_model.dart';
import 'package:plantidentifier/features/community/presentaion/cubit/community_cubit.dart';

class VoteBox extends StatelessWidget {
  final CommunityPostModel post;
  final String voteKey;
  final Color color;
  final bool isVoted;

  const VoteBox({
    super.key,
    required this.post,
    required this.voteKey,
    required this.color,
    required this.isVoted,
  });

  @override
  Widget build(BuildContext context) {
    final displayText = _getDisplayText(voteKey);

    return InkWell(
      onTap: () {
        context.read<CommunityCubit>().votePost(post.id, voteKey);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          // ignore: deprecated_member_use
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
                fontWeight:
                    isVoted ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              post.votes[voteKey].toString(),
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

  String _getDisplayText(String key) {
    switch (key) {
      case 'poisonous':
        return 'Poisonous';
      case 'notPoisonous':
        return 'Safe';
      case 'allergic':
        return 'Allergic';
      default:
        return key;
    }
  }
}
