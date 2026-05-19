import 'package:flutter/material.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../profile/presentation/user_profile_screen.dart';

class SearchScreen
    extends StatefulWidget {

  const SearchScreen({
    super.key,
  });

  @override
  State<SearchScreen>
  createState() =>
      _SearchScreenState();
}

class _SearchScreenState
    extends State<SearchScreen> {

  final supabase =
      Supabase.instance.client;

  final controller =
      TextEditingController();

  List<Map<String, dynamic>>
  users = [];

  bool isLoading = false;

  Future<void> searchUsers(
      String query) async {

    setState(() {
      isLoading = true;
    });

    final response =
    await supabase

        .from('profiles')

        .select()

        .ilike(
          'username',
          '%$query%',
        );

    setState(() {

      users =
          List<Map<String,
              dynamic>>
              .from(response);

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

        title: TextField(

          controller:
          controller,

          onChanged:
          searchUsers,

          style:
          const TextStyle(
            color:
            Colors.white,
          ),

          decoration:
          InputDecoration(

            hintText:
            'Search users',

            hintStyle:
            const TextStyle(
              color:
              Colors.grey,
            ),

            filled: true,

            fillColor:
            Colors.grey[900],

            border:
            OutlineInputBorder(

              borderRadius:
              BorderRadius.circular(
                12,
              ),

              borderSide:
              BorderSide.none,
            ),
          ),
        ),
      ),

      body:

      isLoading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : ListView.builder(

        itemCount:
        users.length,

        itemBuilder:
            (context, index) {

          final user =
          users[index];

          return ListTile(

            onTap: () {

              Navigator.push(

                context,

                MaterialPageRoute(

                  builder: (_) {

                    return UserProfileScreen(
                      user: user,
                    );
                  },
                ),
              );
            },

            leading:
            CircleAvatar(

              backgroundImage:

              user['avatar_url']
              != ''

                  ? NetworkImage(

                user['avatar_url'],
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
              ),
            ),
          );
        },
      ),
    );
  }
}