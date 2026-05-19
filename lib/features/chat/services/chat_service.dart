import 'package:supabase_flutter/supabase_flutter.dart';

class ChatService {

  final supabase =
      Supabase.instance.client;

  Stream<List<Map<String, dynamic>>>
  getMessages({

    required String otherUserId,

  }) {

    final currentUser =
        supabase.auth.currentUser;

    return supabase

        .from('messages')

        .stream(
          primaryKey: ['id'],
        )

        .order(
          'created_at',
          ascending: true,
        )

        .map((messages) {

      return messages.where((msg) {

        return (

            msg['sender_id']
            ==
            currentUser!.id &&

                msg['receiver_id']
                ==
                otherUserId

        ) ||

            (

                msg['sender_id']
                ==
                otherUserId &&

                    msg['receiver_id']
                    ==
                    currentUser.id
            );
      }).toList();
    });
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    final currentUser = supabase.auth.currentUser;

    final response = await supabase
        .from('profiles')
        .select()
        .neq(
          'id',
          currentUser!.id,
        );

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> sendMessage({

    required String receiverId,

    required String message,

  }) async {

    final currentUser =
        supabase.auth.currentUser;

    await supabase
        .from('messages')
        .insert({

      'sender_id':
      currentUser!.id,

      'receiver_id':
      receiverId,

      'message':
      message,

      'created_at':

      DateTime.now()
          .toIso8601String(),
    });
  }
}