import 'package:supabase_flutter/supabase_flutter.dart';

class CommentService {

  final supabase = Supabase.instance.client;

  Future<void> addComment({
    required String postId,
    required String comment,
  }) async {
    final currentUser = supabase.auth.currentUser;

    await supabase.from('comments').insert({
      'post_id': postId,
      'user_id': currentUser!.id,
      'content': comment,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Stream<List<Map<String, dynamic>>> getComments({
    required String postId,
  }) {
    return supabase
        .from('comments')
        .stream(primaryKey: ['id'])
        .eq('post_id', postId)
        .order('created_at')
        .map((comments) {
      return comments
          .map<Map<String, dynamic>>((comment) => Map<String, dynamic>.from(comment))
          .toList();
    });
  }
}
