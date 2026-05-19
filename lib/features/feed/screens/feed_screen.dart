import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';

import '../../stories/services/story_service.dart';

import '../../stories/presentation/story_viewer_screen.dart';

import '../../profile/presentation/user_profile_screen.dart';

import '../presentation/comments_screen.dart';

import '../services/feed_service.dart';
import '../services/like_service.dart';

class FeedScreen extends StatefulWidget {

  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() =>
      _FeedScreenState();
}

class _FeedScreenState
    extends State<FeedScreen> {

  final FeedService feedService =
      FeedService();

  final StoryService storyService =
      StoryService();

  final LikeService likeService =
      LikeService();

  List<Map<String, dynamic>>
  stories = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadStories();
  }

  Future<void> loadStories()
  async {

    final fetchedStories =
    await storyService.getStories();

    setState(() {

      stories = fetchedStories;

      isLoading = false;
    });
  }

  Future<void> createStory()
  async {

    await storyService.createStory();

    loadStories();
  }

  Future<void> showCreatePostDialog()
  async {

    final captionController =
        TextEditingController();

    await showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor:
          Colors.black,

          title: const Text(

            "Create Post",

            style: TextStyle(
              color:
              Colors.white,
            ),
          ),

          content: TextField(

            controller:
            captionController,

            style:
            const TextStyle(
              color:
              Colors.white,
            ),

            decoration:
            const InputDecoration(

              hintText:
              "Write caption",

              hintStyle:
              TextStyle(
                color:
                Colors.grey,
              ),
            ),
          ),

          actions: [

            TextButton(

              onPressed: () async {

                Navigator.pop(context);

                await feedService
                    .createPost(

                  caption:
                  captionController
                      .text,
                );
              },

              child: const Text(
                "Post",
              ),
            ),
          ],
        );
      },
    );
  }

  void openStory(int index) {

    Navigator.push(

      context,

      MaterialPageRoute(

        builder: (_) {

          return StoryViewerScreen(

            stories: stories,

            initialIndex: index,
          );
        },
      ),
    );
  }

  void openProfile(
      Map<String, dynamic> user) {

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
  }

  Widget buildStoryRing(
      Map<String, dynamic> story) {

    return Container(

      padding:
      const EdgeInsets.all(3),

      decoration:
      const BoxDecoration(

        shape:
        BoxShape.circle,

        gradient:
        LinearGradient(

          colors: [

            Colors.purple,

            Colors.pink,

            Colors.orange,
          ],
        ),
      ),

      child: CircleAvatar(

        radius: 32,

        backgroundColor:
        Colors.black,

        child: CircleAvatar(

          radius: 28,

          backgroundImage:

          story['profiles']
          ['avatar_url'] !=
              ''

              ? CachedNetworkImageProvider(

            story['profiles']
            ['avatar_url'],
          )

              : null,

          child:

          story['profiles']
          ['avatar_url'] ==
              ''

              ? const Icon(
            Icons.person,
          )

              : null,
        ),
      ),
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

        title: const Text(

          "Pockito",

          style: TextStyle(

            fontWeight:
            FontWeight.bold,

            fontSize: 28,
          ),
        ),

        actions: [

          IconButton(

            onPressed:
            showCreatePostDialog,

            icon: const Icon(
              Icons.add_box_outlined,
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

        onRefresh: loadStories,

        child: ListView(

          children: [

            // STORIES
            SizedBox(

              height: 115,

              child: ListView.builder(

                scrollDirection:
                Axis.horizontal,

                itemCount:
                stories.length + 1,

                itemBuilder:
                    (context, index) {

                  if (index == 0) {

                    return GestureDetector(

                      onTap:
                      createStory,

                      child: Container(

                        width: 90,

                        margin:
                        const EdgeInsets
                            .all(10),

                        child: Column(

                          children: [

                            Container(

                              padding:
                              const EdgeInsets
                                  .all(3),

                              decoration:
                              const BoxDecoration(

                                shape:
                                BoxShape.circle,

                                gradient:
                                LinearGradient(

                                  colors: [

                                    Colors.blue,

                                    Colors.cyan,
                                  ],
                                ),
                              ),

                              child:
                              const CircleAvatar(

                                radius: 32,

                                backgroundColor:
                                Colors.black,

                                child:
                                CircleAvatar(

                                  radius: 28,

                                  child: Icon(
                                    Icons.add,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(
                              height: 8,
                            ),

                            const Text(

                              'Your Story',

                              style:
                              TextStyle(

                                color:
                                Colors.white,

                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final story =
                  stories[index - 1];

                  return GestureDetector(

                    onTap: () {

                      openStory(
                        index - 1,
                      );
                    },

                    child: Container(

                      width: 90,

                      margin:
                      const EdgeInsets
                          .all(10),

                      child: Column(

                        children: [

                          buildStoryRing(
                            story,
                          ),

                          const SizedBox(
                            height: 8,
                          ),

                          Text(

                            story['profiles']
                            ['username'],

                            style:
                            const TextStyle(

                              color:
                              Colors.white,

                              fontSize: 12,
                            ),

                            overflow:
                            TextOverflow
                                .ellipsis,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // POSTS
            StreamBuilder<
                List<Map<String,
                    dynamic>>>(

              stream:
              feedService
                  .getPosts(),

              builder:
                  (context, snapshot) {

                if (!snapshot
                    .hasData) {

                  return const Center(
                    child:
                    CircularProgressIndicator(),
                  );
                }

                final posts =
                    snapshot.data!;

                return ListView.builder(

                  shrinkWrap: true,

                  physics:
                  const NeverScrollableScrollPhysics(),

                  itemCount:
                  posts.length,

                  itemBuilder:
                      (context, index) {

                    final post =
                    posts[index];

                    return Container(

                      margin:
                      const EdgeInsets.only(
                        bottom: 25,
                      ),

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                        children: [

                          // HEADER
                          Padding(

                            padding:
                            const EdgeInsets
                                .symmetric(

                              horizontal: 12,

                              vertical: 10,
                            ),

                            child: GestureDetector(

                              onTap: () {

                                openProfile(
                                  post[
                                  'profiles'],
                                );
                              },

                              child: Row(

                                children: [

                                  CircleAvatar(

                                    radius: 18,

                                    backgroundImage:

                                    post['profiles']
                                    ['avatar_url'] !=
                                        ''

                                        ? CachedNetworkImageProvider(

                                      post['profiles']
                                      [
                                      'avatar_url'],
                                    )

                                        : null,

                                    child:

                                    post['profiles']
                                    [
                                    'avatar_url'] ==
                                        ''

                                        ? const Icon(
                                      Icons.person,
                                    )

                                        : null,
                                  ),

                                  const SizedBox(
                                    width: 10,
                                  ),

                                  Text(

                                    post['profiles']
                                    ['username'],

                                    style:
                                    const TextStyle(

                                      color:
                                      Colors.white,

                                      fontWeight:
                                      FontWeight.bold,
                                    ),
                                  ),

                                  const Spacer(),

                                  PopupMenuButton(

                                    color:
                                    Colors.grey[900],

                                    icon:
                                    const Icon(

                                      Icons.more_vert,

                                      color:
                                      Colors.white,
                                    ),

                                    itemBuilder:
                                        (context) {

                                      return [

                                        const PopupMenuItem(

                                          value:
                                          'delete',

                                          child: Text(

                                            'Delete Post',

                                            style:
                                            TextStyle(
                                              color:
                                              Colors.white,
                                            ),
                                          ),
                                        ),
                                      ];
                                    },

                                    onSelected:
                                        (value) async {

                                      if (value ==
                                          'delete') {

                                        await feedService
                                            .deletePost(

                                          postId:
                                          post['id'],
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // IMAGE
                          GestureDetector(

                            onDoubleTap: () {

                              likeService
                                  .toggleLike(

                                postId:
                                post['id'],
                              );
                            },

                            child:
                            ClipRRect(

                              borderRadius:
                              BorderRadius
                                  .circular(
                                8,
                              ),

                              child:
                              CachedNetworkImage(

                                imageUrl:
                                post[
                                'image_url'],

                                width:
                                double.infinity,

                                height: 420,

                                fit:
                                BoxFit.cover,

                                placeholder:
                                    (context,
                                    url) {

                                  return Container(

                                    color:
                                    Colors.grey[900],

                                    child:
                                    const Center(

                                      child:
                                      CircularProgressIndicator(),
                                    ),
                                  );
                                },

                                errorWidget:
                                    (context,
                                    url,
                                    error) {

                                  return Container(

                                    color:
                                    Colors.grey[900],

                                    child:
                                    const Icon(

                                      Icons.error,

                                      color:
                                      Colors.white,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                          // ACTIONS
                          Padding(

                            padding:
                            const EdgeInsets
                                .all(12),

                            child: Column(

                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                              children: [

                                Row(

                                  children: [

                                    StreamBuilder<bool>(

                                      stream:
                                      likeService
                                          .isLiked(

                                        postId:
                                        post['id'],
                                      ),

                                      builder:
                                          (context,
                                          snapshot) {

                                        final liked =
                                            snapshot
                                                .data ??
                                                false;

                                        return GestureDetector(

                                          onTap: () {

                                            likeService
                                                .toggleLike(

                                              postId:
                                              post['id'],
                                            );
                                          },

                                          child: Icon(

                                            liked

                                                ? Icons.favorite

                                                : Icons.favorite_border,

                                            color:

                                            liked

                                                ? Colors.red

                                                : Colors.white,

                                            size: 30,
                                          ),
                                        );
                                      },
                                    ),

                                    const SizedBox(
                                      width: 18,
                                    ),

                                    GestureDetector(

                                      onTap: () {

                                        Navigator.push(

                                          context,

                                          MaterialPageRoute(

                                            builder: (_) {

                                              return CommentsScreen(

                                                postId:
                                                post['id'],
                                              );
                                            },
                                          ),
                                        );
                                      },

                                      child:
                                      const Icon(

                                        Icons
                                            .chat_bubble_outline,

                                        color:
                                        Colors.white,

                                        size: 28,
                                      ),
                                    ),

                                    const SizedBox(
                                      width: 18,
                                    ),

                                    const Icon(

                                      Icons.send,

                                      color:
                                      Colors.white,

                                      size: 28,
                                    ),

                                    const Spacer(),

                                    const Icon(

                                      Icons
                                          .bookmark_border,

                                      color:
                                      Colors.white,

                                      size: 28,
                                    ),
                                  ],
                                ),

                                const SizedBox(
                                  height: 10,
                                ),

                                StreamBuilder<int>(

                                  stream:
                                  likeService
                                      .getLikeCount(

                                    postId:
                                    post['id'],
                                  ),

                                  builder:
                                      (context,
                                      snapshot) {

                                    final likes =
                                        snapshot.data ??
                                            0;

                                    return Text(

                                      '$likes likes',

                                      style:
                                      const TextStyle(

                                        color:
                                        Colors.white,

                                        fontWeight:
                                        FontWeight.bold,
                                      ),
                                    );
                                  },
                                ),

                                const SizedBox(
                                  height: 6,
                                ),

                                RichText(

                                  text: TextSpan(

                                    children: [

                                      TextSpan(

                                        text:
                                        '${post['profiles']['username']} ',

                                        style:
                                        const TextStyle(

                                          color:
                                          Colors.white,

                                          fontWeight:
                                          FontWeight.bold,
                                        ),
                                      ),

                                      TextSpan(

                                        text:
                                        post['caption'],

                                        style:
                                        const TextStyle(

                                          color:
                                          Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}