import 'package:flutter/material.dart';

import '../services/chat_service.dart';

class ChatScreen
    extends StatefulWidget {

  final String otherUserId;
  final String username;

  const ChatScreen({

    super.key,

    required this.otherUserId,

    required this.username,
  });

  @override
  State<ChatScreen>
  createState() =>
      _ChatScreenState();
}

class _ChatScreenState
    extends State<ChatScreen> {

  final ChatService
  chatService =
      ChatService();

  final TextEditingController
      messageController =
      TextEditingController();

  final ScrollController
      scrollController =
      ScrollController();

  Future<void> sendMessage()
  async {

    if (messageController.text
        .trim()
        .isEmpty) {
      return;
    }

    await chatService.sendMessage(

      receiverId:
      widget.otherUserId,

      message:
      messageController.text,
    );

    messageController.clear();

    Future.delayed(

      const Duration(
        milliseconds: 200,
      ),

          () {

        if (scrollController
            .hasClients) {

          scrollController
              .jumpTo(

            scrollController
                .position
                .maxScrollExtent,
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor:
      Colors.black,

      appBar: AppBar(

        backgroundColor:
        Colors.black,

        elevation: 0,

        title: Row(

          children: [

            const CircleAvatar(

              child: Icon(
                Icons.person,
              ),
            ),

            const SizedBox(
              width: 12,
            ),

            Column(

              crossAxisAlignment:
              CrossAxisAlignment
                  .start,

              children: [

                Text(

                  widget.username,

                  style:
                  const TextStyle(
                    fontSize: 16,
                  ),
                ),

                const Text(

                  'Active now',

                  style: TextStyle(

                    color:
                    Colors.green,

                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      body: Column(

        children: [

          // MESSAGES
          Expanded(

            child:
            StreamBuilder<
                List<Map<String,
                    dynamic>>>(

              stream:
              chatService
                  .getMessages(

                otherUserId:
                widget.otherUserId,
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

                final messages =
                    snapshot.data!;

                if (messages
                    .isEmpty) {

                  return const Center(

                    child: Text(

                      'Start chatting',

                      style:
                      TextStyle(
                        color:
                        Colors.white,
                      ),
                    ),
                  );
                }

                return ListView.builder(

                  controller:
                  scrollController,

                  padding:
                  const EdgeInsets
                      .all(12),

                  itemCount:
                  messages.length,

                  itemBuilder:
                      (context,
                      index) {

                    final message =
                    messages[index];

                    final isMe =
                        message[
                        'is_me'] ==
                            true;

                    return Align(

                      alignment:

                      isMe

                          ? Alignment
                          .centerRight

                          : Alignment
                          .centerLeft,

                      child: Container(

                        margin:
                        const EdgeInsets
                            .only(
                          bottom: 10,
                        ),

                        padding:
                        const EdgeInsets
                            .symmetric(

                          horizontal: 14,

                          vertical: 10,
                        ),

                        constraints:
                        const BoxConstraints(
                          maxWidth: 280,
                        ),

                        decoration:
                        BoxDecoration(

                          color:

                          isMe

                              ? Colors.blue

                              : Colors.grey
                              .shade900,

                          borderRadius:
                          BorderRadius
                              .circular(
                            18,
                          ),
                        ),

                        child: Column(

                          crossAxisAlignment:

                          isMe

                              ? CrossAxisAlignment.end

                              : CrossAxisAlignment.start,

                          children: [

                            Text(

                              message[
                              'content'],

                              style:
                              const TextStyle(
                                color:
                                Colors.white,

                                fontSize:
                                15,
                              ),
                            ),

                            const SizedBox(
                              height: 5,
                            ),

                            Text(

                              message[
                              'created_at']

                                  .toString()

                                  .substring(
                                11,
                                16,
                              ),

                              style:
                              const TextStyle(

                                color:
                                Colors.white70,

                                fontSize:
                                10,
                              ),
                            ),
                          ],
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
                .all(12),

            decoration:
            BoxDecoration(

              color:
              Colors.black,

              border: Border(

                top: BorderSide(

                  color:
                  Colors.grey
                      .shade900,
                ),
              ),
            ),

            child: Row(

              children: [

                Expanded(

                  child: TextField(

                    controller:
                    messageController,

                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                    ),

                    decoration:
                    InputDecoration(

                      hintText:
                      'Message...',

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
                        BorderSide.none,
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
                    sendMessage,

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