import 'package:supabase_flutter/supabase_flutter.dart';

import 'notification_service.dart';

class LikeService {

  final supabase =
      Supabase.instance.client;

  final NotificationService
  notificationService =
      NotificationService();

  // TOGGLE LIKE
  Future<void> toggleLike({

    required String postId,

  }) async {

    final currentUser =
        supabase.auth.currentUser;

    final existingLike =
    await supabase

        .from('likes')

        .select()

        .eq(
          'post_id',
          postId,
        )

        .eq(
          'user_id',
          currentUser!.id,
        );

    // UNLIKE
    if (existingLike
        .isNotEmpty) {

      await supabase
          .from('likes')
          .delete()

          .eq(
            'post_id',
            postId,
          )

          .eq(
            'user_id',
            currentUser.id,
          );

      return;
    }

    // LIKE
    await supabase
        .from('likes')
        .insert({

      'post_id':
      postId,

      'user_id':
      currentUser.id,
    });

    // GET POST OWNER
    final post =
    await supabase

        .from('posts')

        .select()

        .eq(
          'id',
          postId,
        )

        .single();

    // CREATE NOTIFICATION
    if (post['user_id']
    != currentUser.id) {

      await notificationService
          .createNotification(

        receiverId:
        post['user_id'],

        type:
        'like',

        content:
        'Someone liked your post',
      );
    }
  }

  // IS LIKED
  Stream<bool> isLiked({

    required String postId,

  }) {

    final currentUser =
        supabase.auth.currentUser;

    return supabase

        .from('likes')

        .stream(
          primaryKey: ['id'],
        )

        .map((likes) {

      return likes.any((like) {

        return

        like['post_id']
        == postId &&

            like['user_id']
                == currentUser!.id;
      });
    });
  }

  // LIKE COUNT
  Stream<int> getLikeCount({

    required String postId,

  }) {

    return supabase

        .from('likes')

        .stream(
          primaryKey: ['id'],
        )

        .eq(
          'post_id',
          postId,
        )

        .map((likes) {

      return likes.length;
    });
  }
}