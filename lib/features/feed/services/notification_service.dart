import 'package:supabase_flutter/supabase_flutter.dart';

class NotificationService {

  final supabase =
      Supabase.instance.client;

  // CREATE NOTIFICATION
  Future<void> createNotification({

    required String receiverId,

    required String type,

    required String content,

  }) async {

    final currentUser =
        supabase.auth.currentUser;

    await supabase
        .from('notifications')
        .insert({

      'receiver_id':
      receiverId,

      'sender_id':
      currentUser!.id,

      'type':
      type,

      'content':
      content,
    });
  }

  // GET NOTIFICATIONS
  Stream<List<Map<String, dynamic>>>
  getNotifications() {

    final currentUser =
        supabase.auth.currentUser;

    return supabase

        .from('notifications')

        .stream(
          primaryKey: ['id'],
        )

        .eq(
          'receiver_id',
          currentUser!.id,
        )

        .order(
          'created_at',
          ascending: false,
        );
  }
}