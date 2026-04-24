// features/community/data/model/comment_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class CommentModel {
  final String id;
  final String postId;
  final String userId;
  final String userName;
  final String text;
  final DateTime timestamp;

  CommentModel({
    required this.id,
    required this.postId,
    required this.userId,
    required this.userName,
    required this.text,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
        "postId": postId,
        "userId": userId,
        "userName": userName,
        "text": text,
        "timestamp": timestamp,
      };

  Map<String, dynamic> toCreateMap() => {
        "postId": postId,
        "userId": userId,
        "userName": userName,
        "text": text,
        "timestamp": FieldValue.serverTimestamp(),
      };

  factory CommentModel.fromMap(Map<String, dynamic> map, String docId) {
    return CommentModel(
      id: docId,
      postId: map["postId"] ?? "",
      userId: map["userId"] ?? "",
      userName: map["userName"] ?? "Unknown",
      text: map["text"] ?? "",
      timestamp: (map["timestamp"] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }
}