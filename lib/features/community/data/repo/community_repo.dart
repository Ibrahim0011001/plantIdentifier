import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:plantidentifier/features/community/data/model/comment_model.dart';

import '../model/community_post_model.dart';

class CommunityRepo {
  final FirebaseFirestore firestore;

  final FirebaseAuth auth;

  CommunityRepo(this.firestore, this.auth);

  File? selectedImage;

  Future<void> addPost(CommunityPostModel post) async {
    try {
      final userId = auth.currentUser?.uid;

      if (userId == null) {
        throw Exception("User not logged in");
      }

      String? imageUrl;

      // لو فيه صورة
      if (post.imageUrl != null && post.imageUrl!.isNotEmpty) {
        imageUrl = await uploadPostsImage(File(post.imageUrl!));
      }

      await firestore.collection("communityPosts").add({
        ...post.toMap(),

        "userId": userId,

        "imageUrl": imageUrl,

        "timestamp": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception("Failed to add post: $e");
    }
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();

    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      selectedImage = File(pickedFile.path);
    } else {
      throw Exception("No image selected");
    }
  }

  Future<String> uploadPostsImage(File imageFile) async {
    try {
      final supabase = Supabase.instance.client;

      final currentUser = auth.currentUser;

      if (currentUser == null) {
        throw Exception('User not logged in');
      }

      final fileName =
          'communityPosts/${currentUser.uid}/${DateTime.now().millisecondsSinceEpoch}.jpg';

      await supabase.storage
          .from('communityPosts')
          .upload(
            fileName,
            imageFile,
            fileOptions: const FileOptions(
              contentType: 'image/jpeg',
              upsert: false,
            ),
          );

      final imageUrl = supabase.storage
          .from('communityPosts')
          .getPublicUrl(fileName);

      return imageUrl;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<String>> getpostsImages(String userId) async {
    final supabase = Supabase.instance.client;

    final files = await supabase.storage
        .from('communityPosts')
        .list(path: userId);

    return files.map((file) {
      final path = 'communityPosts/$userId/${file.name}';

      return supabase.storage.from('communityPosts').getPublicUrl(path);
    }).toList();
  }

  Future<List<CommunityPostModel>> fetchPosts() async {
    final snapshot =
        await firestore
            .collection("communityPosts")
            .orderBy("timestamp", descending: true)
            .get();

    return snapshot.docs
        .map((d) => CommunityPostModel.fromMap(d.data(), d.id))
        .toList();
  }

  Future<List<CommunityPostModel>> fetchUserPosts() async {
    final userId = auth.currentUser?.uid;

    if (userId == null) return [];

    final snapshot =
        await firestore
            .collection("communityPosts")
            .where("userId", isEqualTo: userId)
            .orderBy("timestamp", descending: true)
            .get();

    return snapshot.docs
        .map((d) => CommunityPostModel.fromMap(d.data(), d.id))
        .toList();
  }

  Future<void> updateVote(String postId, String voteKey) async {
    final userId = auth.currentUser?.uid;

    if (userId == null) throw Exception("User not logged in");

    final docRef = firestore.collection("communityPosts").doc(postId);

    await firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(docRef);

      if (!snapshot.exists) return;

      final data = snapshot.data()!;

      final userVotes = Map<String, bool>.from(
        data["userVotes"]?[userId] ?? {},
      );

      if (userVotes[voteKey] == true) {
        final votes = Map<String, int>.from(data["votes"] ?? {});

        votes[voteKey] = (votes[voteKey] ?? 0) - 1;

        userVotes.remove(voteKey);

        transaction.update(docRef, {
          "votes": votes,

          "userVotes.$userId": userVotes,
        });
      } else {
        final votes = Map<String, int>.from(data["votes"] ?? {});

        votes[voteKey] = (votes[voteKey] ?? 0) + 1;

        userVotes[voteKey] = true;

        transaction.update(docRef, {
          "votes": votes,

          "userVotes.$userId": userVotes,
        });
      }
    });
  }

  Future<void> deletePost(String postId) async {
    final userId = auth.currentUser?.uid;

    if (userId == null) throw Exception("User not logged in");

    final docRef = firestore.collection("communityPosts").doc(postId);

    final doc = await docRef.get();

    if (doc.exists && doc.data()?["userId"] == userId) {
      await docRef.delete();
    } else {
      throw Exception("You can only delete your own posts");
    }
  }

  Future<void> updatePost(String postId, Map<String, dynamic> updates) async {
    final userId = auth.currentUser?.uid;

    if (userId == null) throw Exception("User not logged in");

    final docRef = firestore.collection("communityPosts").doc(postId);

    final doc = await docRef.get();

    if (doc.exists && doc.data()?["userId"] == userId) {
      await docRef.update(updates);
    } else {
      throw Exception("You can only update your own posts");
    }
  }

  Future<List<CommentModel>> fetchComments(String postId) async {
    try {
      final snapshot =
          await firestore
              .collection("comments")
              .where("postId", isEqualTo: postId)
              .orderBy(
                "timestamp",
                descending: false,
              ) // ترتيب تصاعدي (الأقدم أولاً)
              .get();

      return snapshot.docs
          .map((d) => CommentModel.fromMap(d.data(), d.id))
          .toList();
    } catch (e) {
      print("Error fetching comments: $e");

      return [];
    }
  }

  Future<void> addComment(CommentModel comment) async {
    final userId = auth.currentUser?.uid;

    if (userId == null) throw Exception("User not logged in");

    try {
      await firestore.collection("comments").add({
        "postId": comment.postId,

        "userId": userId,

        "userName": comment.userName,

        "text": comment.text,

        "timestamp": FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception("Failed to add comment: $e");
    }
  }

  Future<void> deleteComment(String commentId) async {
    final userId = auth.currentUser?.uid;

    if (userId == null) throw Exception("User not logged in");

    final docRef = firestore.collection("comments").doc(commentId);

    final doc = await docRef.get();

    if (doc.exists) {
      final commentUserId = doc.data()?["userId"] as String?;

      if (commentUserId == userId) {
        await docRef.delete();
      } else {
        throw Exception("You can only delete your own comments");
      }
    } else {
      throw Exception("Comment not found");
    }
  }

  Future<void> deleteCommentsForPost(String postId) async {
    try {
      final snapshot =
          await firestore
              .collection("comments")
              .where("postId", isEqualTo: postId)
              .get();

      for (var doc in snapshot.docs) {
        await doc.reference.delete();
      }
    } catch (e) {
      // ignore: avoid_print
      print("Error deleting comments for post: $e");
    }
  }

  Future<void> updateComment(String commentId, String newText) async {
    final userId = auth.currentUser?.uid;

    if (userId == null) throw Exception("User not logged in");

    final docRef = firestore.collection("comments").doc(commentId);

    final doc = await docRef.get();

    if (doc.exists) {
      final commentUserId = doc.data()?["userId"] as String?;

      if (commentUserId == userId) {
        await docRef.update({
          "text": newText,

          "timestamp": FieldValue.serverTimestamp(),
        });
      } else {
        throw Exception("You can only update your own comments");
      }
    } else {
      throw Exception("Comment not found");
    }
  }
}

