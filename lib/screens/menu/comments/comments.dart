import 'package:flutter/material.dart';

class Comment {
  final String id;
  final String text;
  final String? parentId;
  final DateTime timestamp;

  Comment({
    required this.id,
    required this.text,
    this.parentId,
    required this.timestamp,
  });
}

class CommentScreen extends StatefulWidget {
  @override
  State<CommentScreen> createState() => _CommentScreenState();
}

class _CommentScreenState extends State<CommentScreen> {
  final List<Comment> _comments = [];
  final TextEditingController _commentController = TextEditingController();
  String? _replyingTo;

  void _addComment(String text, {String? parentId}) {
    final newComment = Comment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      parentId: parentId,
      timestamp: DateTime.now(),
    );
    setState(() {
      _comments.add(newComment);
      _commentController.clear();
      _replyingTo = null;
    });
  }

  List<Comment> _getReplies(String parentId) {
    return _comments.where((c) => c.parentId == parentId).toList();
  }

  Widget _buildComment(Comment comment, {int indent = 0}) {
    final replies = _getReplies(comment.id);
    return Padding(
      padding: EdgeInsets.only(left: indent * 20.0, top: 8.0, bottom: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              title: Text(comment.text),
              subtitle: Text(
                'Posted on ${comment.timestamp.toLocal()}',
                style: TextStyle(fontSize: 12),
              ),
              trailing: TextButton(
                onPressed: () {
                  setState(() {
                    _replyingTo = comment.id;
                    _commentController.text = '';
                  });
                },
                child: Text('Reply'),
              ),
            ),
          ),
          if (_replyingTo == comment.id)
            Padding(
              padding: const EdgeInsets.only(left: 12.0, top: 4),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: InputDecoration(
                        hintText: 'Write a reply...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send),
                    onPressed: () {
                      if (_commentController.text.trim().isNotEmpty) {
                        _addComment(
                          _commentController.text.trim(),
                          parentId: comment.id,
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ...replies.map((reply) =>
              _buildComment(reply, indent: indent + 1)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topLevelComments =
        _comments.where((c) => c.parentId == null).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Comments')),
      body: Column(
        children: [
          // New top-level comment
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: 'Add a comment...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: () {
                    if (_commentController.text.trim().isNotEmpty) {
                      _addComment(_commentController.text.trim());
                    }
                  },
                ),
              ],
            ),
          ),
          Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: topLevelComments.length,
              itemBuilder: (context, index) {
                return _buildComment(topLevelComments[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
