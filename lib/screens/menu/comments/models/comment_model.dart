// lib/models/comment_model.dart
class Comment {
  final String id;
  final String user;
  final String content;
  final DateTime timestamp;
  int likes;
  List<Comment> replies;
  bool isLiked;

  Comment({
    required this.id,
    required this.user,
    required this.content,
    required this.timestamp,
    this.likes = 0,
    List<Comment>? replies,
    this.isLiked = false,
  }) : replies = replies ?? [];
}
