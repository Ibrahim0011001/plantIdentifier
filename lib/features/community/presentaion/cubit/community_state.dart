import '../../data/model/community_post_model.dart';

abstract class CommunityState {}

class CommunityInitial extends CommunityState {}

class CommunityLoading extends CommunityState {}

class CommunityLoaded extends CommunityState {
  final List<CommunityPostModel> posts;

  CommunityLoaded(this.posts);
}

class CommunityError extends CommunityState {
  final String message;

  CommunityError(this.message);
}

/// للتعليقات لو حابب تديرها من نفس الكيوبت
class CommentsLoaded extends CommunityState {
  final String postId;

  CommentsLoaded(this.postId);
}