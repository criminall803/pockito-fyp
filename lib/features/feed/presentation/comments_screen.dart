import 'package:flutter/material.dart';

import '../services/comment_service.dart';

class CommentsScreen
    extends StatefulWidget {

  final String postId;

  const CommentsScreen({

    super.key,

    required this.postId,
  });

  @override
  State<CommentsScreen>
  createState() =>
      _CommentsScreenState();
}

class _CommentsScreenState
    extends State<CommentsScreen> {

  final CommentService
  commentService =
      CommentService();

  final TextEditingController
      commentController =
      TextEditingController();

  Future<void> addComment()
  async {

    if (commentController.text
        .trim()
        .isEmpty) {
      return;
    }

    await commentService
        .addComment(

      postId:
      widget.postId,

      comment:
      commentController.text,
    );

    commentController.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Colors.black,

      appBar: AppBar(

        backgroundColor:
        Colors.black,

        title:
        const Text(
          'Comments',
        ),
      ),

      body: Column(

        children: [

          // COMMENTS
          Expanded(

            child: StreamBuilder<
                List<Map<String,
                    dynamic>>>(

              stream:
              commentService
                  .getComments(

                postId:
                widget.postId,
              ),

              builder:
                  (context, snapshot) {

                if (!snapshot
                    .hasData) {

                  return const Center(
                    child:
                    CircularProgressIndicator(),
                  );
                }

                final comments =
                    snapshot.data!;

                if (comments
                    .isEmpty) {

                  return const Center(

                    child: Text(

                      'No comments yet',

                      style:
                      TextStyle(
                        color:
                        Colors
                            .white,
                      ),
                    ),
                  );
                }

                return ListView
                    .builder(

                  itemCount:
                  comments.length,

                  itemBuilder:
                      (context,
                      index) {

                    final comment =
                    comments[index];

                    return ListTile(

                      title: Text(

                        comment[
                        'comment'],

                        style:
                        const TextStyle(
                          color:
                          Colors
                              .white,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // INPUT
          Container(

            padding:
            const EdgeInsets
                .all(10),

            child: Row(

              children: [

                Expanded(

                  child: TextField(

                    controller:
                    commentController,

                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                    ),

                    decoration:
                    InputDecoration(

                      hintText:
                      'Add comment',

                      hintStyle:
                      const TextStyle(
                        color:
                        Colors.grey,
                      ),

                      filled: true,

                      fillColor:
                      Colors.grey
                          .shade900,

                      border:
                      OutlineInputBorder(

                        borderRadius:
                        BorderRadius
                            .circular(
                          30,
                        ),

                        borderSide:
                        BorderSide
                            .none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                CircleAvatar(

                  backgroundColor:
                  Colors.blue,

                  child: IconButton(

                    onPressed:
                    addComment,

                    icon: const Icon(
                      Icons.send,

                      color:
                      Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}