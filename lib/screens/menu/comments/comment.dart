// import 'package:flutter/material.dart';
// import 'dart:math';



// class Comments extends StatefulWidget {
//   @override
//   State<Comments> createState() => _CommentsPageState();
// }

// class _CommentsPageState extends State<Comments> {
//   List<Comment> comments = [];
//   final TextEditingController commentController = TextEditingController();
//   final Map<String, TextEditingController> replyControllers = {};

//   void _addComment(String text, {String? parentId}) {
//     final newComment = Comment(
//       id: Random().nextInt(100000).toString(),
//       user: 'You',
//       content: text,
//       timestamp: DateTime.now(),
//     );

//     setState(() {
//       if (parentId == null) {
//         comments.add(newComment);
//       } else {
//         final parent = _findCommentById(parentId);
//         parent?.replies.add(newComment);
//       }
//     });
//   }

//   void _toggleLike(Comment comment) {
//     setState(() {
//       comment.isLiked = !comment.isLiked;
//       comment.likes += comment.isLiked ? 1 : -1;
//     });
//   }

//   Comment? _findCommentById(String id) {
//     for (var comment in comments) {
//       if (comment.id == id) return comment;
//       for (var reply in comment.replies) {
//         if (reply.id == id) return reply;
//       }
//     }
//     return null;
//   }

//   Widget _buildComment(Comment comment, {bool isReply = false}) {
//     replyControllers[comment.id] ??= TextEditingController();

//     return Container(
//       margin: EdgeInsets.only(left: isReply ? 32 : 8, top: 8),
//       padding: EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: isReply ? Colors.grey[100] : Colors.grey[200],
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(comment.user, style: TextStyle(fontWeight: FontWeight.bold)),
//           SizedBox(height: 4),
//           Text(comment.content),
//           Row(
//             children: [
//               IconButton(
//                 icon: Icon(
//                   Icons.thumb_up,
//                   color: comment.isLiked ? Colors.blue : Colors.grey,
//                 ),
//                 onPressed: () => _toggleLike(comment),
//               ),
//               Text('${comment.likes}'),
//               TextButton(
//                 child: Text('Reply'),
//                 onPressed: () {
//                   setState(() {
//                     // Trigger reply UI to show
//                     replyControllers[comment.id] = replyControllers[comment.id]!;
//                   });
//                 },
//               ),
//             ],
//           ),
//           if (replyControllers.containsKey(comment.id))
//             Padding(
//               padding: const EdgeInsets.only(top: 8),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       controller: replyControllers[comment.id],
//                       decoration: InputDecoration(hintText: 'Write a reply...'),
//                     ),
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.send),
//                     onPressed: () {
//                       final replyText = replyControllers[comment.id]!.text;
//                       if (replyText.isNotEmpty) {
//                         _addComment(replyText, parentId: comment.id);
//                         replyControllers[comment.id]!.clear();
//                       }
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ...comment.replies.map((r) => _buildComment(r, isReply: true)).toList(),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Comments')),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView(
//               padding: EdgeInsets.all(8),
//               children: comments.map((c) => _buildComment(c)).toList(),
//             ),
//           ),
//           Divider(height: 1),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: commentController,
//                     decoration: InputDecoration(hintText: 'Add a comment...'),
//                   ),
//                 ),
//                 IconButton(
//                   icon: Icon(Icons.send),
//                   onPressed: () {
//                     final text = commentController.text;
//                     if (text.isNotEmpty) {
//                       _addComment(text);
//                       commentController.clear();
//                     }
//                   },
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class Comment {
//   final String id;
//   final String user;
//   final String content;
//   final DateTime timestamp;
//   int likes;
//   List<Comment> replies;
//   bool isLiked;

//   Comment({
//     required this.id,
//     required this.user,
//     required this.content,
//     required this.timestamp,
//     this.likes = 0,
//     this.replies = const [],
//     this.isLiked = false,
//   });
// }






import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';

class Basic extends StatefulWidget {
  const Basic({super.key});

  @override
  BasicState createState() => BasicState();
}

class BasicState extends State<Basic> {
  final _chatController = InMemoryChatController();

  @override
  void dispose() {
    _chatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Chat(
        chatController: _chatController,
        currentUserId: 'user1',
        onMessageSend: (text) {
          _chatController.insertMessage(
            TextMessage(
              // Better to use UUID or similar for the ID - IDs must be unique
              id: '${Random().nextInt(1000) + 1}',
              authorId: 'user1',
              createdAt: DateTime.now().toUtc(),
              text: text,
            ),
          );
        },
        resolveUser: (UserID id) async {
          return User(id: id, name: 'John Doe');
        },
      ),
    );
  }
}
