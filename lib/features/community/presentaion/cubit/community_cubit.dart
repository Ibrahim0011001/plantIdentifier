
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:plantidentifier/features/community/data/model/comment_model.dart';

import 'package:plantidentifier/features/community/data/model/community_post_model.dart';

import 'package:plantidentifier/features/community/data/repo/community_repo.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'community_state.dart';

class CommunityCubit extends Cubit<CommunityState> {
  final CommunityRepo repo;

  String? currentFilter;

  CommunityCubit(this.repo) : super(CommunityInitial());
 Future<String> uploadPostImage(String imagePath) async {
  return await repo.uploadPostsImage(
    File(imagePath),
  );
}
    
  Future<void> loadPosts() async {
    emit(CommunityLoading());

    try {
      List<CommunityPostModel> posts;

      if (currentFilter == 'my_posts') {
        posts = await repo.fetchPosts();
      } else {
        posts = await repo.fetchPosts();
      }

      emit(CommunityLoaded(posts));
    } catch (e) {
      emit(CommunityError(e.toString()));
    }
  }

  Future<void> changeFilter(String? filter) async {
    currentFilter = filter;

    await loadPosts();
  }

  Future<void> createPost(CommunityPostModel post,  ) async {
    try {
      await repo.addPost(post,);
      await loadPosts();
    } catch (e) {
      emit(CommunityError(e.toString()));
    }
  }


  Future<void> votePost(String postId, String voteKey) async {
    try {
      await repo.updateVote(postId, voteKey);

      await loadPosts();
    } catch (e) {
      emit(CommunityError(e.toString()));
    }
  }

  Future<void> deletePost(String postId) async {
    try {
      await repo.deletePost(postId);

      await loadPosts();
    } catch (e) {
      emit(CommunityError(e.toString()));
    }
  }

  Future<void> updatePost(String postId, Map<String, dynamic> updates) async {
    try {
      await repo.updatePost(postId, updates);

      await loadPosts();
    } catch (e) {
      emit(CommunityError(e.toString()));
    }
  }

  User? getCurrentUser() {
    return repo.auth.currentUser;
  }

  // ==================== COMMENTS METHODS ====================


  Future<List<CommentModel>> loadComments(String postId) async {
    try {
      return await repo.fetchComments(postId);
    } catch (e) {
      emit(CommunityError(e.toString()));

      return [];
    }
  }


  Future<void> addComment(CommentModel comment) async {
    try {
      await repo.addComment(comment);
    } catch (e) {
      emit(CommunityError(e.toString()));

      throw Exception(e);
    }
  }



  Future<void> deleteComment(String commentId) async {
    try {
      await repo.deleteComment(commentId);
    } catch (e) {
      emit(CommunityError(e.toString()));

      throw Exception(e);
    }
  }



  Future<void> updateComment(String commentId, String newText) async {
    try {
      await repo.updateComment(commentId, newText);
    } catch (e) {
      emit(CommunityError(e.toString()));

      throw Exception(e);
    }
  }}
 


