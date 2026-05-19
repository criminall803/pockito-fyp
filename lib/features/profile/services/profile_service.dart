import 'package:image_picker/image_picker.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../feed/services/notification_service.dart';

class ProfileService {

  final supabase =
      Supabase.instance.client;

  final NotificationService
  notificationService =
      NotificationService();

  // GET PROFILE
  Future<Map<String, dynamic>>
  getProfile() async {

    final user =
        supabase.auth.currentUser;

    final response =
    await supabase

        .from('profiles')

        .select()

        .eq(
          'id',
          user!.id,
        )

        .single();

    return response;
  }

  // UPDATE PROFILE
  Future<void> updateProfile({

    required String username,

    required String bio,

  }) async {

    final user =
        supabase.auth.currentUser;

    await supabase
        .from('profiles')
        .update({

      'username': username,

      'bio': bio,

    }).eq(
      'id',
      user!.id,
    );
  }

  // UPLOAD AVATAR
  Future<void> uploadAvatar()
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

    // UPLOAD IMAGE
    await supabase.storage

        .from('avatars')

        .uploadBinary(
      fileName,
      bytes,
    );

    final imageUrl =
    supabase.storage

        .from('avatars')

        .getPublicUrl(fileName);

    final user =
        supabase.auth.currentUser;

    // UPDATE PROFILE
    await supabase
        .from('profiles')
        .update({

      'avatar_url':
      imageUrl,

    }).eq(
      'id',
      user!.id,
    );
  }

  // USER POSTS
  Future<List<Map<String, dynamic>>>
  getUserPosts() async {

    final user =
        supabase.auth.currentUser;

    final response =
    await supabase

        .from('posts')

        .select()

        .eq(
          'user_id',
          user!.id,
        )

        .order(
          'created_at',
          ascending: false,
        );

    return List<Map<String, dynamic>>
        .from(response);
  }

  // FOLLOW USER
  Future<void> followUser({
    required String userId,
  }) async {

    final currentUser =
        supabase.auth.currentUser;

    await supabase
        .from('followers')
        .insert({

      'follower_id':
      currentUser!.id,

      'following_id':
      userId,
    });

    // NOTIFICATION
    if (currentUser.id !=
        userId) {

      await notificationService
          .createNotification(

        receiverId:
        userId,

        type:
        'follow',

        content:
        'Someone followed you',
      );
    }
  }

  // UNFOLLOW USER
  Future<void> unfollowUser({
    required String userId,
  }) async {

    final currentUser =
        supabase.auth.currentUser;

    await supabase
        .from('followers')
        .delete()

        .eq(
          'follower_id',
          currentUser!.id,
        )

        .eq(
          'following_id',
          userId,
        );
  }

  // IS FOLLOWING
  Stream<bool> isFollowing({
    required String userId,
  }) {

    final currentUser =
        supabase.auth.currentUser;

    return supabase

        .from('followers')

        .stream(
          primaryKey: ['id'],
        )

        .map((followers) {

      return followers.any((follower) {

        return

        follower['follower_id']
        == currentUser!.id &&

            follower['following_id']
                == userId;
      });
    });
  }

  // FOLLOWERS COUNT
  Stream<int> followersCount({
    required String userId,
  }) {

    return supabase

        .from('followers')

        .stream(
          primaryKey: ['id'],
        )

        .eq(
          'following_id',
          userId,
        )

        .map((followers) {

      return followers.length;
    });
  }

  // FOLLOWING COUNT
  Stream<int> followingCount({
    required String userId,
  }) {

    return supabase

        .from('followers')

        .stream(
          primaryKey: ['id'],
        )

        .eq(
          'follower_id',
          userId,
        )

        .map((following) {

      return following.length;
    });
  }
}