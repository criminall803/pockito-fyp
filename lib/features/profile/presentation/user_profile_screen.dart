import 'package:flutter/material.dart';

import '../services/profile_service.dart';

class UserProfileScreen
    extends StatefulWidget {

  final Map<String, dynamic>
  user;

  const UserProfileScreen({

    super.key,

    required this.user,
  });

  @override
  State<UserProfileScreen>
  createState() =>
      _UserProfileScreenState();
}

class _UserProfileScreenState
    extends State<UserProfileScreen> {

  final ProfileService
  profileService =
      ProfileService();

  List<Map<String, dynamic>>
  posts = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadPosts();
  }

  Future<void> loadPosts()
  async {

    final response =
    await profileService
        .supabase

        .from('posts')

        .select()

        .eq(
          'user_id',
          widget.user['id'],
        )

        .order(
          'created_at',
          ascending: false,
        );

    setState(() {

      posts =
          List<Map<String,
              dynamic>>
              .from(response);

      isLoading = false;
    });
  }

  Future<void> toggleFollow(
      bool isFollowing)
  async {

    if (isFollowing) {

      await profileService
          .unfollowUser(

        userId:
        widget.user['id'],
      );

    } else {

      await profileService
          .followUser(

        userId:
        widget.user['id'],
      );
    }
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

        title: Text(
          widget.user['username'],
        ),
      ),

      body:

      isLoading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : SingleChildScrollView(

        child: Column(

          children: [

            const SizedBox(
              height: 20,
            ),

            // PROFILE INFO
            Padding(

              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 20,
              ),

              child: Row(

                children: [

                  CircleAvatar(

                    radius: 45,

                    backgroundImage:

                    widget.user[
                    'avatar_url']
                    != ''

                        ? NetworkImage(

                      widget.user[
                      'avatar_url'],
                    )

                        : null,

                    child:
                    widget.user[
                    'avatar_url']
                    == ''

                        ? const Icon(

                      Icons.person,

                      size: 45,
                    )

                        : null,
                  ),

                  const Spacer(),

                  // POSTS
                  Column(

                    children: [

                      Text(

                        posts.length
                            .toString(),

                        style:
                        const TextStyle(

                          color:
                          Colors.white,

                          fontWeight:
                          FontWeight.bold,

                          fontSize:
                          20,
                        ),
                      ),

                      const Text(

                        'Posts',

                        style:
                        TextStyle(
                          color:
                          Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // FOLLOWERS
                  StreamBuilder<int>(

                    stream:
                    profileService
                        .followersCount(

                      userId:
                      widget.user['id'],
                    ),

                    builder:
                        (context,
                        snapshot) {

                      final followers =
                          snapshot.data ??
                              0;

                      return Column(

                        children: [

                          Text(

                            followers
                                .toString(),

                            style:
                            const TextStyle(

                              color:
                              Colors.white,

                              fontWeight:
                              FontWeight.bold,

                              fontSize:
                              20,
                            ),
                          ),

                          const Text(

                            'Followers',

                            style:
                            TextStyle(
                              color:
                              Colors.white,
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const Spacer(),

                  // FOLLOWING
                  StreamBuilder<int>(

                    stream:
                    profileService
                        .followingCount(

                      userId:
                      widget.user['id'],
                    ),

                    builder:
                        (context,
                        snapshot) {

                      final following =
                          snapshot.data ??
                              0;

                      return Column(

                        children: [

                          Text(

                            following
                                .toString(),

                            style:
                            const TextStyle(

                              color:
                              Colors.white,

                              fontWeight:
                              FontWeight.bold,

                              fontSize:
                              20,
                            ),
                          ),

                          const Text(

                            'Following',

                            style:
                            TextStyle(
                              color:
                              Colors.white,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // USERNAME
            Padding(

              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 20,
              ),

              child: Align(

                alignment:
                Alignment
                    .centerLeft,

                child: Text(

                  widget.user[
                  'username'],

                  style:
                  const TextStyle(

                    color:
                    Colors.white,

                    fontWeight:
                    FontWeight.bold,

                    fontSize:
                    16,
                  ),
                ),
              ),
            ),

            const SizedBox(
              height: 8,
            ),

            // FOLLOW BUTTON
            Padding(

              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 20,
              ),

              child:
              StreamBuilder<bool>(

                stream:
                profileService
                    .isFollowing(

                  userId:
                  widget.user['id'],
                ),

                builder:
                    (context,
                    snapshot) {

                  final isFollowing =
                      snapshot.data ??
                          false;

                  return SizedBox(

                    width:
                    double.infinity,

                    child:
                    ElevatedButton(

                      onPressed: () {

                        toggleFollow(
                          isFollowing,
                        );
                      },

                      style:
                      ElevatedButton
                          .styleFrom(

                        backgroundColor:

                        isFollowing

                            ? Colors
                            .grey[900]

                            : Colors
                            .blue,
                      ),

                      child: Text(

                        isFollowing

                            ? 'Following'

                            : 'Follow',
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(
              height: 25,
            ),

            // POSTS GRID
            GridView.builder(

              shrinkWrap: true,

              physics:
              const NeverScrollableScrollPhysics(),

              itemCount:
              posts.length,

              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(

                crossAxisCount: 3,

                crossAxisSpacing:
                2,

                mainAxisSpacing:
                2,
              ),

              itemBuilder:
                  (context, index) {

                final post =
                posts[index];

                return Image.network(

                  post[
                  'image_url'],

                  fit:
                  BoxFit.cover,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}