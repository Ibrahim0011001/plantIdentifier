import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:test123/features/community/data/model/comment_model.dart';

import 'package:test123/features/community/data/model/community_post_model.dart';

import 'package:test123/features/community/data/repo/community_repo.dart';

import 'package:firebase_auth/firebase_auth.dart';



import 'community_state.dart';



class CommunityCubit extends Cubit<CommunityState> {

  final CommunityRepo repo;

  String? currentFilter; // 'all' or 'my_posts'



  CommunityCubit(this.repo) : super(CommunityInitial());



  // تحميل كل البوستات

  Future<void> loadPosts() async {

    emit(CommunityLoading());

    try {

      List<CommunityPostModel> posts;

     

      if (currentFilter == 'my_posts') {

        posts = await repo.fetchUserPosts();

      } else {

        posts = await repo.fetchPosts();

      }

     

      emit(CommunityLoaded(posts));

    } catch (e) {

      emit(CommunityError(e.toString()));

    }

  }



  // تغيير الفلتر

  Future<void> changeFilter(String? filter) async {

    currentFilter = filter;

    await loadPosts();

  }



  // إضافة بوست جديد

  Future<void> createPost(CommunityPostModel post) async {

    try {

      await repo.addPost(post);

      await loadPosts();

    } catch (e) {

      emit(CommunityError(e.toString()));

    }

  }



  // التصويت على بوست

  Future<void> votePost(String postId, String voteKey) async {

    try {

      await repo.updateVote(postId, voteKey);

      await loadPosts();

    } catch (e) {

      emit(CommunityError(e.toString()));

    }

  }



  // حذف بوست

  Future<void> deletePost(String postId) async {

    try {

      await repo.deletePost(postId);

      await loadPosts();

    } catch (e) {

      emit(CommunityError(e.toString()));

    }

  }



  // تحديث بوست

  Future<void> updatePost(String postId, Map<String, dynamic> updates) async {

    try {

      await repo.updatePost(postId, updates);

      await loadPosts();

    } catch (e) {

      emit(CommunityError(e.toString()));

    }

  }



  // الحصول على المستخدم الحالي

  User? getCurrentUser() {

    return repo.auth.currentUser;

  }

 

  // ==================== COMMENTS METHODS ====================

 

  // تحميل تعليقات بوست

  Future<List<CommentModel>> loadComments(String postId) async {

    try {

      return await repo.fetchComments(postId);

    } catch (e) {

      emit(CommunityError(e.toString()));

      return [];

    }

  }



  // إضافة تعليق

  Future<void> addComment(CommentModel comment) async {

    try {

      await repo.addComment(comment);

    } catch (e) {

      emit(CommunityError(e.toString()));

      throw Exception(e);

    }

  }



  // حذف تعليق

  Future<void> deleteComment(String commentId) async {

    try {

      await repo.deleteComment(commentId);

    } catch (e) {

      emit(CommunityError(e.toString()));

      throw Exception(e);

    }

  }



  // تحديث تعليق

  Future<void> updateComment(String commentId, String newText) async {

    try {

      await repo.updateComment(commentId, newText);

    } catch (e) {

      emit(CommunityError(e.toString()));

      throw Exception(e);

    }

  }





}