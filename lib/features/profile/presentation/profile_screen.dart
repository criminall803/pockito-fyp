import 'package:flutter/material.dart';

import '../../auth/presentation/login_screen.dart';

import '../services/profile_service.dart';

import '../../auth/services/auth_service.dart';

class ProfileScreen
    extends StatefulWidget {

  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen>
  createState() =>
      _ProfileScreenState();
}

class _ProfileScreenState
    extends State<ProfileScreen> {

  final ProfileService
  profileService =
      ProfileService();

  final AuthService
  authService =
      AuthService();

  Map<String, dynamic>?
  profile;

  List<Map<String, dynamic>>
  posts = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadProfile();
  }

  Future<void> loadProfile()
  async {

    final loadedProfile =
    await profileService
        .getProfile();

    final loadedPosts =
    await profileService
        .getUserPosts();

    setState(() {

      profile =
          loadedProfile;

      posts =
          loadedPosts;

      isLoading = false;
    });
  }

  Future<void> editProfile()
  async {

    final usernameController =
    TextEditingController(

      text:
      profile?['username']
          ?? '',
    );

    final bioController =
    TextEditingController(

      text:
      profile?['bio']
          ?? '',
    );

    await showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor:
          Colors.black,

          title: const Text(

            "Edit Profile",

            style: TextStyle(
              color:
              Colors.white,
            ),
          ),

          content: Column(

            mainAxisSize:
            MainAxisSize.min,

            children: [

              TextField(

                controller:
                usernameController,

                style:
                const TextStyle(
                  color:
                  Colors.white,
                ),

                decoration:
                const InputDecoration(
                  hintText:
                  "Username",
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              TextField(

                controller:
                bioController,

                style:
                const TextStyle(
                  color:
                  Colors.white,
                ),

                decoration:
                const InputDecoration(
                  hintText:
                  "Bio",
                ),
              ),
            ],
          ),

          actions: [

            TextButton(

              onPressed: () async {

                await profileService
                    .updateProfile(

                  username:
                  usernameController
                      .text,

                  bio:
                  bioController
                      .text,
                );

                Navigator.pop(
                    context);

                loadProfile();
              },

              child: const Text(
                "Save",
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> logout()
  async {

    await authService
        .logout();

    if (!mounted) {
      return;
    }

    Navigator.pushAndRemoveUntil(

      context,

      MaterialPageRoute(

        builder: (_) {

          return const LoginScreen();
        },
      ),

          (route) => false,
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

        title: Text(

          profile?['username']
              ?? '',

          style:
          const TextStyle(

            fontWeight:
            FontWeight.bold,
          ),
        ),

        actions: [

          IconButton(

            onPressed: logout,

            icon: const Icon(
              Icons.logout,
            ),
          ),
        ],
      ),

      body:

      isLoading

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : RefreshIndicator(

        onRefresh:
        loadProfile,

        child:
        SingleChildScrollView(

          physics:
          const AlwaysScrollableScrollPhysics(),

          child: Column(

            children: [

              const SizedBox(
                height: 20,
              ),

              // TOP PROFILE SECTION
              Padding(

                padding:
                const EdgeInsets
                    .symmetric(
                  horizontal: 20,
                ),

                child: Row(

                  children: [

                    // AVATAR
                    GestureDetector(

                      onTap: () async {

                        await profileService
                            .uploadAvatar();

                        loadProfile();
                      },

                      child: CircleAvatar(

                        radius: 45,

                        backgroundImage:

                        profile?[
                        'avatar_url']
                        != ''

                            ? NetworkImage(

                          profile?[
                          'avatar_url'],
                        )

                            : null,

                        child:

                        profile?[
                        'avatar_url']
                        == ''

                            ? const Icon(

                          Icons.person,

                          size: 45,
                        )

                            : null,
                      ),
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

                            fontSize: 20,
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
                        profile!['id'],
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

                                fontSize: 20,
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
                        profile!['id'],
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

                                fontSize: 20,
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

                    profile?[
                    'username']
                        ?? '',

                    style:
                    const TextStyle(

                      color:
                      Colors.white,

                      fontWeight:
                      FontWeight.bold,

                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 5,
              ),

              // BIO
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

                    profile?['bio']
                        ?? '',

                    style:
                    const TextStyle(
                      color:
                      Colors.white70,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              // EDIT BUTTON
              Padding(

                padding:
                const EdgeInsets
                    .symmetric(
                  horizontal: 20,
                ),

                child: SizedBox(

                  width:
                  double.infinity,

                  child: ElevatedButton(

                    onPressed:
                    editProfile,

                    style:
                    ElevatedButton
                        .styleFrom(

                      backgroundColor:
                      Colors.grey[900],
                    ),

                    child: const Text(
                      'Edit Profile',
                    ),
                  ),
                ),
              ),

              const SizedBox(
                height: 25,
              ),

              // GRID ICON
              const Icon(

                Icons.grid_on,

                color:
                Colors.white,
              ),

              const SizedBox(
                height: 15,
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

                  crossAxisSpacing: 2,

                  mainAxisSpacing: 2,
                ),

                itemBuilder:
                    (context,
                    index) {

                  final post =
                  posts[index];

                  return GestureDetector(

                    onTap: () {

                      showDialog(

                        context:
                        context,

                        builder: (_) {

                          return Dialog(

                            backgroundColor:
                            Colors.black,

                            child:
                            Image.network(

                              post[
                              'image_url'],

                              fit:
                              BoxFit.cover,
                            ),
                          );
                        },
                      );
                    },

                    child:
                    Image.network(

                      post[
                      'image_url'],

                      fit:
                      BoxFit.cover,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}