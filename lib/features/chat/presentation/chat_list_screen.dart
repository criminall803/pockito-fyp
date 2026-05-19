import 'package:flutter/material.dart';

import '../services/chat_service.dart';

import 'chat_screen.dart';

class ChatListScreen
    extends StatefulWidget {

  const ChatListScreen({
    super.key,
  });

  @override
  State<ChatListScreen>
  createState() =>
      _ChatListScreenState();
}

class _ChatListScreenState
    extends State<ChatListScreen> {

  final ChatService
  chatService =
      ChatService();

  List<Map<String, dynamic>>
  users = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadUsers();
  }

  Future<void> loadUsers()
  async {

    final fetchedUsers =
    await chatService.getUsers();

    setState(() {

      users = fetchedUsers;

      isLoading = false;
    });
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

        title: const Text(

          'Messages',

          style: TextStyle(

            fontWeight:
            FontWeight.bold,
          ),
        ),
      ),

      body:

      isLoading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : users.isEmpty

          ? const Center(

        child: Text(

          'No users found',

          style:
          TextStyle(
            color:
            Colors.white,
          ),
        ),
      )

          : ListView.builder(

        itemCount:
        users.length,

        itemBuilder:
            (context, index) {

          final user =
          users[index];

          return Container(

            margin:
            const EdgeInsets
                .symmetric(

              horizontal: 12,

              vertical: 5,
            ),

            decoration:
            BoxDecoration(

              color:
              Colors.grey[900],

              borderRadius:
              BorderRadius
                  .circular(
                16,
              ),
            ),

            child: ListTile(

              contentPadding:
              const EdgeInsets
                  .symmetric(

                horizontal: 14,

                vertical: 8,
              ),

              leading:
              CircleAvatar(

                radius: 28,

                backgroundImage:

                user['avatar_url']
                != ''

                    ? NetworkImage(
                  user[
                  'avatar_url'],
                )

                    : null,

                child:
                user['avatar_url']
                == ''

                    ? const Icon(
                  Icons.person,
                )

                    : null,
              ),

              title: Text(

                user['username'],

                style:
                const TextStyle(

                  color:
                  Colors.white,

                  fontWeight:
                  FontWeight.bold,

                  fontSize: 16,
                ),
              ),

              subtitle:
              const Text(

                'Tap to chat',

                style:
                TextStyle(
                  color:
                  Colors.grey,
                ),
              ),

              trailing:
              Container(

                width: 10,
                height: 10,

                decoration:
                const BoxDecoration(

                  color:
                  Colors.green,

                  shape:
                  BoxShape.circle,
                ),
              ),

              onTap: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) {

                      return ChatScreen(

                        otherUserId:
                        user['id'],

                        username:
                        user['username'],
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}