// import 'package:comment_tree/data/comment.dart';
// import 'package:comment_tree/widgets/comment_tree_widget.dart';
// import 'package:comment_tree/widgets/tree_theme_data.dart';
// import 'package:flutter/material.dart';


// class CommentPage extends StatefulWidget {
//   // CommentPage({Key? key, required this.title}) : super(key: key);

//   // final String title;

//   @override
//   _CommentPageState createState() => _CommentPageState();
// }

// class _CommentPageState extends State<CommentPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         // title: Text(widget.title),
//       ),
//       body: Container(
//          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//         child: CommentTreeWidget<Comment, Comment>(
//           Comment(
//               avatar: 'null',
//               userName: 'null',
//               content: 'felangel made felangel/cubit_and_beyond public '),
//           [
//             Comment(
//                 avatar: 'null',
//                 userName: 'null',
//                 content: 'A Dart template generator which helps teams'),
//             Comment(
//                 avatar: 'null',
//                 userName: 'null',
//                 content:
//                     'A Dart template generator which helps teams generator which helps teams generator which helps teams'),
//             Comment(
//                 avatar: 'null',
//                 userName: 'null',
//                 content: 'A Dart template generator which helps teams'),
//             Comment(
//                 avatar: 'null',
//                 userName: 'null',
//                 content:
//                     'A Dart template generator which helps teams generator which helps teams '),
//           ],
//           treeThemeData:
//               TreeThemeData(lineColor: Colors.green[500]!, lineWidth: 3),
//           avatarRoot: (context, data) => PreferredSize(
//             preferredSize: Size.fromRadius(18),
//             child: CircleAvatar(
//               radius: 18,
//               backgroundColor: Colors.grey,
//               backgroundImage: AssetImage('assets/avatar_2.png'),
//             ),
            
//           ),
//           avatarChild: (context, data) => PreferredSize(
//             preferredSize: Size.fromRadius(12),
//             child: CircleAvatar(
//               radius: 12,
//               backgroundColor: Colors.grey,
//               backgroundImage: AssetImage('assets/avatar_1.png'),
//             ),
            
//           ),
//           contentChild: (context, data) {
//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//                   decoration: BoxDecoration(
//                       color: Colors.grey[100],
//                       borderRadius: BorderRadius.circular(12)),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'dangngocduc',
//                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.w600, color: Colors.black),
//                       ),
//                       SizedBox(
//                         height: 4,
//                       ),
//                       Text(
//                         '${data.content}',
//                         style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                             fontWeight: FontWeight.w300, color: Colors.black),
//                       ),
//                     ],
//                   ),
//                 ),
//                 DefaultTextStyle(
//                   style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                       color: Colors.grey[700], fontWeight: FontWeight.bold),
//                   child: Padding(
//                     padding: EdgeInsets.only(top: 4),
//                     child: Row(
//                       children: [
//                         SizedBox(
//                           width: 8,
//                         ),
//                         Text('Like'),
//                         SizedBox(
//                           width: 24,
//                         ),
//                         Text('Reply'),
//                       ],
//                     ),
//                   ),
//                 )
//               ],
//             );
//           },
//           contentRoot: (context, data) {
//             return Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   padding: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
//                   decoration: BoxDecoration(
//                       color: Colors.grey[100],
//                       borderRadius: BorderRadius.circular(12)),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'dangngocduc',
//                         style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                             fontWeight: FontWeight.w600, color: Colors.black),
//                       ),
//                       SizedBox(
//                         height: 4,
//                       ),
//                       Text(
//                         '${data.content}',
//                         style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                             fontWeight: FontWeight.w300, color: Colors.black),
//                       ),
//                     ],
//                   ),
//                 ),
//                 DefaultTextStyle(
//                   style: Theme.of(context).textTheme.bodySmall!.copyWith(
//                       color: Colors.grey[700], fontWeight: FontWeight.bold),
//                   child: Padding(
//                     padding: EdgeInsets.only(top: 4),
//                     child: Row(
//                       children: [
//                         SizedBox(
//                           width: 8,
//                         ),
//                         Text('Like'),
//                         SizedBox(
//                           width: 24,
//                         ),
//                         Text('Reply'),
//                       ],
//                     ),
//                   ),
//                 )
//               ],
//             );
//           },
//         ),
       
//       ),
//     );
//   }
// }











// import 'package:flutter/material.dart';
// import 'package:comment_tree/comment_tree.dart';
// import 'package:flutter_initicon/flutter_initicon.dart';

// class CommentPage extends StatefulWidget {
//   const CommentPage({super.key});

//   @override
//   State<CommentPage> createState() => _CommentScreenState();
// }

// class _CommentScreenState extends State<CommentPage> {
//   List<CommentModel> comments = [
//     CommentModel(
//       userName: 'Alice',
//       content: 'This is a top-level comment.',
//       children: [
//         CommentModel(userName: 'Bob', content: 'Nice point!'),
//         CommentModel(userName: 'Charlie', content: 'I agree.'),
//       ],
//     ),
//   ];

//   final TextEditingController _controller = TextEditingController();
//   int? replyingToIndex;

//   void _addComment(String text) {
//     setState(() {
//       if (replyingToIndex == null) {
//         comments.add(CommentModel(userName: 'You', content: text));
//       } else {
//         comments[replyingToIndex!].children.add(
//           CommentModel(userName: 'You', content: text),
//         );
//         replyingToIndex = null;
//       }
//       _controller.clear();
//     });
//   }

//   Widget _buildCommentTree(CommentModel comment) {
//   return CommentTreeWidget<CommentModel, CommentModel>(
//     comment,
//     comment.children,
//     treeThemeData: const TreeThemeData(
//       lineColor: Colors.grey,
//       lineWidth: 1,
//     ),
//     avatarRoot: (context, data) => PreferredSize(
//   preferredSize: const Size(40, 40),
//   child: CircleAvatar(child: Text(data.userName[0])),
// ),//CircleAvatar(child: Text(data.userName[0])),
//     avatarChild: (context, data) => PreferredSize(
//   preferredSize: const Size(32, 32),
//   child: CircleAvatar(child: Text(data.userName[0])),
// ),//CircleAvatar(child: Text(data.userName[0])),
//     contentRoot: (context, data) => _buildCommentContent(data, isParent: true),
//     contentChild: (context, data) => _buildCommentContent(data, isParent: false),
//   );
// }



//   Widget _buildCommentContent(CommentModel data, {required bool isParent}) {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: isParent ? Colors.grey[200] : Colors.grey[100],
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(data.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
//           const SizedBox(height: 4),
//           Text(data.content),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Comment Tree')),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: comments.length,
//               itemBuilder: (context, index) {
//                 return GestureDetector(
//                   onLongPress: () {
//                     setState(() {
//                       replyingToIndex = index;
//                       FocusScope.of(context).requestFocus(FocusNode());
//                     });
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text('Replying to ${comments[index].userName}')),
//                     );
//                   },
//                   child: _buildCommentTree(comments[index]),
//                 );
//               },
//             ),
//           ),
//           const Divider(),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: TextField(
//                     controller: _controller,
//                     decoration: InputDecoration(
//                       hintText: replyingToIndex != null
//                           ? 'Reply to ${comments[replyingToIndex!].userName}'
//                           : 'Add a comment...',
//                       border: const OutlineInputBorder(),
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.send),
//                   onPressed: () {
//                     if (_controller.text.isNotEmpty) {
//                       _addComment(_controller.text.trim());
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

// class CommentModel {
//   final String userName;
//   final String content;
//   final List<CommentModel> children;

//   CommentModel({
//     required this.userName,
//     required this.content,
//     List<CommentModel>? children,
//   }) : children = children ?? [];
// }



import 'package:flutter/material.dart';
import 'package:comment_tree/comment_tree.dart';
import 'package:flutter_initicon/flutter_initicon.dart';


class CommentModel {
  final String userName;
  String content;
  List<CommentModel> children;
  bool isLiked;

  CommentModel({
    required this.userName,
    required this.content,
    List<CommentModel>? children,
    this.isLiked = false,
  }) : children = children ?? [];
}


class CommentPage extends StatefulWidget {
  @override
  State<CommentPage> createState() => _CommentScreenState();
}

class _CommentScreenState extends State<CommentPage> with AutomaticKeepAliveClientMixin  {
  @override
  bool get wantKeepAlive => true;
  List<CommentModel> comments = [
    CommentModel(
      userName: 'Lou',
      content: 'Just testing...',
      children: [
        CommentModel(userName: 'Asma', content: 'Ok!'),
      ],
    ),
  ];

  CommentModel? replyingTo;
  final TextEditingController _inputController = TextEditingController();

  void _toggleLike(CommentModel comment) {
    setState(() {
      comment.isLiked = !comment.isLiked;
    });
  }

  void _submitCommentOrReply() {
  final text = _inputController.text.trim();
  if (text.isEmpty) return;

  setState(() {
    if (replyingTo != null) {
      replyingTo!.children.add(
        CommentModel(userName: 'You', content: text),
      );
      replyingTo = null;
    } else {
      comments.add(
        CommentModel(userName: 'You', content: text),
      );
    }
    _inputController.clear();
  });
}



 Widget _buildCommentContent(CommentModel comment, {required bool isParent}) {
  bool isEditing = false;
  final TextEditingController _editController = TextEditingController(text: comment.content);

  return StatefulBuilder(
    builder: (context, setLocalState) {
      return Flexible(
              child:Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isParent ? Colors.grey[200] : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(comment.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),

            // Show either text or editable textfield
            if (!isEditing)
              Text(comment.content)
            else
            TextField(
                controller: _editController,
                maxLines: null,
                autofocus: true,
              ),
            
            Row(
              children: [
                if (!isEditing)
                  TextButton(
                    onPressed: () {
                      setState(() {
                        replyingTo = comment;
                        _inputController.text = '';
                      });
                    },
                    child: const Text('Reply', style:TextStyle(color: Colors.deepPurple)),
                  ),

                IconButton(
                  icon: Icon(
                    comment.isLiked ? Icons.favorite : Icons.favorite_border,
                    color: comment.isLiked ? Colors.red : Colors.grey,
                    size: 20,
                  ),
                  onPressed: () => _toggleLike(comment),
                ),

                // Edit button toggles editing mode
                // IconButton(
                //   icon: const Icon(Icons.edit, size: 20),
                //   onPressed: () {
                //     setLocalState(() {
                //       isEditing = true;
                //     });
                //   },
                // ),
                if (!isEditing)
  IconButton(
    icon: const Icon(Icons.edit, size: 20, color:Color.fromRGBO(117, 117, 117, 1),),
    onPressed: () {
      setLocalState(() {
        isEditing = true;
      });
    },
  ),


                // Save button shows only in editing mode
                if (isEditing)
                  IconButton(
                    icon: const Icon(Icons.check, size: 20, color: Colors.green),
                    onPressed: () {
                      setState(() {
                        comment.content = _editController.text;
                      });
                      setLocalState(() {
                        isEditing = false;
                      });
                    },
                  ),

                // Cancel editing button
                if (isEditing)
                  IconButton(
                    icon: const Icon(Icons.close, size: 20, color: Colors.red),
                    onPressed: () {
                      setLocalState(() {
                        isEditing = false;
                        _editController.text = comment.content; // reset
                      });
                    },
                  ),

                // Delete button with confirmation
                IconButton(
                  icon: const Icon(Icons.delete, size: 20, color: Colors.grey),
                  onPressed: () {
                   showDialog(
  context: context,
  builder: (context) => Theme(
    data: Theme.of(context).copyWith(
      colorScheme: const ColorScheme.light(
        primary: Colors.green,     // For text selection, etc.
        onPrimary: Colors.white,   // Text on primary color
        surface: Colors.white,     // Background of dialog
        onSurface: Colors.black,   // Default text
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: Colors.green, // "Cancel" button
        ),
      ),
    ),
    child: AlertDialog(
      shape: RoundedRectangleBorder(
     borderRadius: BorderRadius.all(
        Radius.circular(8),
     ),
   ),
      title: const Text('Delete Comment?'),
      content: const Text('Are you sure you want to delete this comment?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            _deleteComment(comment);
            Navigator.pop(context);
          },
          child: const Text('Delete', style: TextStyle(color: Colors.red)),
        ),
      ],
    ),
  ),
);

                  },
                ),
              ],
            )
          ],
        ),
              ),
      );
    },
  );
}

void _deleteComment(CommentModel comment) {
  setState(() {
    bool removed = comments.remove(comment);
    if (!removed) {
      // Try recursively removing from children
      void recursiveRemove(List<CommentModel> list) {
        list.removeWhere((c) => c == comment);
        for (var c in list) {
          recursiveRemove(c.children);
        }
      }
      recursiveRemove(comments);
    }
    if (replyingTo == comment) replyingTo = null;
  });
}


  Widget _buildCommentTree(CommentModel comment) {
    return CommentTreeWidget<CommentModel, CommentModel>(
       comment,
       comment.children,
      treeThemeData: const TreeThemeData(lineColor: Colors.grey, lineWidth: 1),
      avatarRoot: (context, data) => PreferredSize(
        preferredSize: const Size(40, 40),
        child: CircleAvatar(child: Text(data.userName[0])),
      ),
      avatarChild: (context, data) => PreferredSize(
        preferredSize: const Size(32, 32),
        child: CircleAvatar(child: Text(data.userName[0])),
      ),
      contentRoot: (context, data) => _buildCommentContent(data, isParent: true),
      contentChild: (context, data) => _buildCommentContent(data, isParent: false),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
    data: Theme.of(context).copyWith(
      colorScheme: Theme.of(context).colorScheme.copyWith(
        primary: Colors.green,
        secondary: Colors.greenAccent,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      iconTheme: const IconThemeData(color: Colors.green),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: Colors.green),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.green,
      ),
    ),
    child:
    SafeArea(child: 
    Scaffold(
      appBar: PreferredSize(
    preferredSize: Size.fromHeight(kToolbarHeight),
    child: Material(
      elevation: 6,
      shadowColor: Colors.black.withOpacity(0.3),
      child:AppBar(
        elevation: 0, // default is 4; increase for stronger shadow
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false, // <- disables leading icon
        title: Padding(
          padding: EdgeInsets.symmetric(vertical:15),
        child:ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Initicon(
                text: "Asma AID",
                size: 40,
                style: TextStyle(fontSize: 14,),
                backgroundColor: Colors.green,
              ),
          title: Text('Mme. Asma AID', style: TextStyle(color: Colors.black)),
          subtitle: Text('Commercial', style: TextStyle(color: Colors.black54)),
        ),
        ),
      ),
    ),
      ),
      backgroundColor: Color(0xFFF8F9FB),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: comments.length,
              separatorBuilder: (_, __) => const SizedBox(height: 20),
              itemBuilder: (context, index) {
                return _buildCommentTree(comments[index]);
              },
            ),
          ),
          if (replyingTo != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Replying to: ${replyingTo!.userName}',
                        style: const TextStyle(fontStyle: FontStyle.italic)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      setState(() {
                        replyingTo = null;
                      });
                    },
                  )
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _inputController,
                    decoration: InputDecoration(
                      hintText: replyingTo != null ? 'Write a reply...' : 'Add a comment...',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _submitCommentOrReply,
                )
              ],
            ),
          )
        ],
      ),
    ),
    ),
    );
  }
}
