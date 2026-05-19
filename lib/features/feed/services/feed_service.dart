import 'package:image_picker/image_picker.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

class FeedService {

  final supabase =
      Supabase.instance.client;

  // REALTIME POSTS
  Stream<List<Map<String, dynamic>>>
  getPosts() {

    return supabase
        .from('posts')
        .stream(
          primaryKey: ['id'],
        )

        .order(
          'created_at',
          ascending: false,
        )

        .asyncMap((posts) async {

      List<Map<String, dynamic>>
      enrichedPosts = [];

      for (var post in posts) {

        final profile =
        await supabase
            .from('profiles')
            .select()

            .eq(
              'id',
              post['user_id'],
            )

            .single();

        enrichedPosts.add({

          ...post,

          'profiles': profile,
        });
      }

      return enrichedPosts;
    });
  }

  // CREATE POST
  Future<void> createPost({

    required String caption,

  }) async {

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

    // UPLOAD IMAGE
    await supabase.storage
        .from('posts')
        .uploadBinary(
      fileName,
      bytes,
    );

    final imageUrl =
    supabase.storage
        .from('posts')
        .getPublicUrl(fileName);

    final user =
        supabase.auth.currentUser;

    // INSERT POST
    await supabase
        .from('posts')
        .insert({

      'user_id': user!.id,

      'caption': caption,

      'image_url': imageUrl,

      'likes_count': 0,
    });
  }

  // DELETE POST
  Future<void> deletePost({
    required String postId,
  }) async {

    await supabase

        .from('posts')

        .delete()

        .eq(
          'id',
          postId,
        );
  }
}