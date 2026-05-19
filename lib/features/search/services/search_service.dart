import 'package:supabase_flutter/supabase_flutter.dart';

class SearchService {

  final supabase =
      Supabase.instance.client;

  Future<List<Map<String, dynamic>>>
  searchUsers(String query)
  async {

    if (query.isEmpty) {
      return [];
    }

    final response =
    await supabase

        .from('profiles')

        .select()

        .ilike(
          'username',
          '%$query%',
        )

        .limit(20);

    return List<Map<String, dynamic>>
        .from(response);
  }
}