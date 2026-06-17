import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:plantidentifier/core/core.dart';

import 'package:plantidentifier/features/community/data/repo/community_repo.dart';
import 'package:plantidentifier/features/community/presentaion/cubit/community_cubit.dart';
import 'package:plantidentifier/features/community/presentaion/cubit/community_state.dart';
import 'package:plantidentifier/features/community/presentaion/screens/add_screen.dart';
import 'package:plantidentifier/features/community/presentaion/screens/widgets/community_post_card.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = CommunityCubit(
          CommunityRepo(
           FirebaseFirestore.instance,
         FirebaseAuth.instance
          ),
        );
        cubit.loadPosts();
        return cubit;
      },
      child: Scaffold(
     

        body: BlocBuilder<CommunityCubit, CommunityState>(
          builder: (context, state) {
            if (state is CommunityLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is CommunityError) {
              return ErrorStateWidget(
                error: state.message,
                onRetry: () {
                  context.read<CommunityCubit>().loadPosts();
                },
              );
            }

            if (state is CommunityLoaded) {
              final posts = state.posts;

              if (posts.isEmpty) {
                return const NoItemsWidget(
                  icon: Icons.local_florist,
                  title: 'No posts yet',
                  subtitle: 'Be the first to share!',
                );
              }

              return RefreshIndicator(
                onRefresh: () =>
                    context.read<CommunityCubit>().loadPosts(),
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return CommunityPostCard(post: post);
                  },
                ),
              );
            }

            return const SizedBox();
          },
        ),

        /// ================= ADD BUTTON =================
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.green[700],
          child: const Icon(Icons.add),

          onPressed: () async {
            await Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const AddScreen()),
            );

            if (context.mounted) {
              context.read<CommunityCubit>().loadPosts();
            }
          },
        ),
      ),
    );
  }
} 

