// lib/widgets/comment_widget.dart
import 'package:flutter/material.dart';
import '../models/comment_model.dart';

class CommentWidget extends StatefulWidget {
  final Comment comment;
  final Function(String text, String parentId) onReply;
  final Function(Comment) onLike;

  const CommentWidget({
    super.key,
    required this.comment,
    required this.onReply,
    required this.onLike,
  });

  @override
  State<CommentWidget> createState() => _CommentWidgetState();
}

class _CommentWidgetState extends State<CommentWidget> {
  final TextEditingController replyController = TextEditingController();
  bool showReplyField = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.comment.user, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(widget.comment.content),
          Row(
            children: [
              IconButton(
                icon: Icon(
                  Icons.thumb_up,
                  color: widget.comment.isLiked ? Colors.blue : Colors.grey,
                ),
                onPressed: () {
                  widget.onLike(widget.comment);
                  setState(() {}); // Refresh local UI
                },
              ),
              Text('${widget.comment.likes}'),
              TextButton(
                child: const Text('Reply'),
                onPressed: () {
                  setState(() {
                    showReplyField = !showReplyField;
                  });
                },
              ),
            ],
          ),
          if (showReplyField)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: replyController,
                    decoration: const InputDecoration(hintText: 'Write a reply...'),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final text = replyController.text;
                    if (text.isNotEmpty) {
                      widget.onReply(text, widget.comment.id);
                      replyController.clear();
                      setState(() => showReplyField = false);
                    }
                  },
                ),
              ],
            ),
          const SizedBox(height: 8),
          ...widget.comment.replies.map((reply) => Padding(
                padding: const EdgeInsets.only(left: 24.0),
                child: CommentWidget(
                  comment: reply,
                  onReply: widget.onReply,
                  onLike: widget.onLike,
                ),
              )),
        ],
      ),
    );
  }
}
