import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:plantidentifier/features/community/data/model/community_post_model.dart';
import 'package:plantidentifier/features/community/presentaion/cubit/community_cubit.dart';
import 'package:plantidentifier/features/community/presentaion/screens/community_post_details_content.dart';

class CommunityPostDetailsScreen extends StatelessWidget {
  final CommunityPostModel post;

  const CommunityPostDetailsScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<CommunityCubit>(),
      child: CommunityPostDetailsContent(post: post),
    );
  }
}

