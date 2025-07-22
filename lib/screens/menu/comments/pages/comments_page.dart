// lib/pages/comments_page.dart
import 'package:flutter/material.dart';
import '../models/comment_model.dart';
import '../widgets/comment_widget.dart';
import 'dart:math';

class CommentsPage extends StatefulWidget {
  const CommentsPage({super.key});

  @override
  State<CommentsPage> createState() => _CommentsPageState();
}

class _CommentsPageState extends State<CommentsPage> {
  List<Comment> comments = [];
  final TextEditingController commentController = TextEditingController();

  void _addComment(String text, {String? parentId}) {
    final newComment = Comment(
      id: Random().nextInt(100000).toString(),
      user: 'You',
      content: text,
      timestamp: DateTime.now(),
    );

    setState(() {
      if (parentId == null) {
        comments.add(newComment);
      } else {
        for (var comment in comments) {
          if (comment.id == parentId) {
            comment.replies = [...comment.replies, newComment];
            return;
          }
          for (var reply in comment.replies) {
            if (reply.id == parentId) {
              reply.replies = [...reply.replies, newComment];
              return;
            }
          }
        }
      }
    });
  }

  void _toggleLike(Comment comment) {
    setState(() {
      comment.isLiked = !comment.isLiked;
      comment.likes += comment.isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Comments')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: 12),
              children: comments
                  .map((comment) => CommentWidget(
                        comment: comment,
                        onReply: (text, parentId) => _addComment(text, parentId: parentId),
                        onLike: _toggleLike,
                      ))
                  .toList(),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: commentController,
                    decoration: const InputDecoration(hintText: 'Add a comment...'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final text = commentController.text;
                    if (text.isNotEmpty) {
                      _addComment(text);
                      commentController.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
