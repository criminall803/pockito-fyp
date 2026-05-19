import 'dart:async';

import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';

import '../services/story_service.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class StoryViewerScreen
    extends StatefulWidget {

  final List<Map<String, dynamic>>
  stories;

  final int initialIndex;

  const StoryViewerScreen({

    super.key,

    required this.stories,

    required this.initialIndex,
  });

  @override
  State<StoryViewerScreen>
  createState() =>
      _StoryViewerScreenState();
}

class _StoryViewerScreenState
    extends State<StoryViewerScreen> {

  final StoryService
  storyService =
      StoryService();

  final supabase =
      Supabase.instance.client;

  late int currentIndex;

  late Timer timer;

  double progress = 0;

  @override
  void initState() {
    super.initState();

    currentIndex =
        widget.initialIndex;

    startStory();
  }

  void startStory() {

    progress = 0;

    timer = Timer.periodic(

      const Duration(
        milliseconds: 50,
      ),

          (timer) {

        setState(() {

          progress += 0.01;
        });

        if (progress >= 1) {

          nextStory();
        }
      },
    );
  }

  void nextStory() {

    timer.cancel();

    if (currentIndex <
        widget.stories.length - 1) {

      setState(() {

        currentIndex++;
      });

      startStory();

    } else {

      Navigator.pop(context);
    }
  }

  void previousStory() {

    timer.cancel();

    if (currentIndex > 0) {

      setState(() {

        currentIndex--;
      });

      startStory();

    } else {

      Navigator.pop(context);
    }
  }

  Future<void> deleteStory()
  async {

    final story =
    widget.stories[currentIndex];

    await storyService
        .deleteStory(

      storyId:
      story['id'],
    );

    if (!mounted) return;

    Navigator.pop(context);
  }

  @override
  void dispose() {

    timer.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final story =
    widget.stories[currentIndex];

    final currentUser =
        supabase.auth.currentUser;

    final isOwner =
        currentUser?.id ==
            story['user_id'];

    return Scaffold(

      backgroundColor:
      Colors.black,

      body: GestureDetector(

        onTapDown: (details) {

          final width =
              MediaQuery.of(context)
                  .size
                  .width;

          if (details
              .globalPosition.dx <

              width / 2) {

            previousStory();

          } else {

            nextStory();
          }
        },

        child: Stack(

          children: [

            Positioned.fill(

              child:
              CachedNetworkImage(

                imageUrl:
                story['image_url'],

                fit:
                BoxFit.cover,
              ),
            ),

            Positioned.fill(

              child: Container(
                color:
                Colors.black26,
              ),
            ),

            Positioned(

              top: 50,
              left: 10,
              right: 10,

              child: Column(

                children: [

                  LinearProgressIndicator(

                    value: progress,

                    backgroundColor:
                    Colors.white24,

                    valueColor:
                    const AlwaysStoppedAnimation(

                      Colors.white,
                    ),
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  Row(

                    children: [

                      CircleAvatar(

                        backgroundImage:

                        story['profiles']
                        ['avatar_url']
                        != ''

                            ? CachedNetworkImageProvider(

                          story['profiles']
                          [
                          'avatar_url'],
                        )

                            : null,

                        child:

                        story['profiles']
                        ['avatar_url']
                        == ''

                            ? const Icon(
                          Icons.person,
                        )

                            : null,
                      ),

                      const SizedBox(
                        width: 12,
                      ),

                      Text(

                        story['profiles']
                        ['username'],

                        style:
                        const TextStyle(

                          color:
                          Colors.white,

                          fontWeight:
                          FontWeight.bold,

                          fontSize: 16,
                        ),
                      ),

                      const Spacer(),

                      if (isOwner)

                        IconButton(

                          onPressed:
                          deleteStory,

                          icon: const Icon(

                            Icons.delete,

                            color:
                            Colors.red,
                          ),
                        ),

                      IconButton(

                        onPressed: () {

                          Navigator.pop(
                              context);
                        },

                        icon: const Icon(

                          Icons.close,

                          color:
                          Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}