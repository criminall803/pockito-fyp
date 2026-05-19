import 'package:image_picker/image_picker.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class StoryService {

  final supabase =
      Supabase.instance.client;

  Future<List<Map<String, dynamic>>>
  getStories() async {

    final now =
    DateTime.now()
        .toIso8601String();

    final response =
    await supabase

        .from('stories')

        .select('''
          *,
          profiles (
            username,
            avatar_url
          )
        ''')

        .gt(
          'expires_at',
          now,
        )

        .order(
          'created_at',
          ascending: false,
        );

    final stories =
    List<Map<String, dynamic>>
        .from(response);

    final Map<String,
        Map<String, dynamic>>
    groupedStories = {};

    for (var story in stories) {

      final userId =
      story['user_id'];

      if (!groupedStories
          .containsKey(userId)) {

        groupedStories[userId] = {

          ...story,

          'all_stories': [],
        };
      }

      groupedStories[userId]
      !['all_stories']

          .add(story);
    }

    return groupedStories
        .values
        .toList();
  }

  Future<void> createStory()
  async {

    final picker = ImagePicker();

    final file =
    await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (file == null) return;

    final bytes =
    await file.readAsBytes();

    final fileName =
        '${DateTime.now().millisecondsSinceEpoch}.jpg';

    await supabase.storage
        .from('stories')
        .uploadBinary(
      fileName,
      bytes,
    );

    final imageUrl =
    supabase.storage
        .from('stories')
        .getPublicUrl(fileName);

    final user =
        supabase.auth.currentUser;

    await supabase
        .from('stories')
        .insert({

      'user_id':
      user!.id,

      'image_url':
      imageUrl,

      'expires_at':

      DateTime.now()

          .add(
        const Duration(
          hours: 24,
        ),
      )

          .toIso8601String(),
    });
  }

  Future<void> deleteStory({
    required String storyId,
  }) async {

    await supabase

        .from('stories')

        .delete()

        .eq(
          'id',
          storyId,
        );
  }
}