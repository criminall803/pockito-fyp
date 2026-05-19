import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {

  final SupabaseClient supabase =
      Supabase.instance.client;

  // SIGN UP
  Future<String?> signUp({

    required String email,
    required String password,
    required String username,

  }) async {

    try {

      final response =
      await supabase.auth.signUp(

        email: email,
        password: password,
      );

      final user = response.user;

      if (user != null) {

        // CREATE PROFILE
        await supabase
            .from('profiles')
            .insert({

          'id': user.id,

          'username': username,

          'email': email,

          'bio': '',

          'avatar_url': '',
        });

        // CREATE WALLET
        await supabase
            .from('wallets')
            .insert({

          'user_id': user.id,

          'balance': 1000,
        });
      }

      return null;

    } catch (e) {

      return e.toString();
    }
  }

  // LOGIN
  Future<String?> login({

    required String email,
    required String password,

  }) async {

    try {

      await supabase.auth.signInWithPassword(

        email: email,

        password: password,
      );

      return null;

    } catch (e) {

      return e.toString();
    }
  }

  // LOGOUT
  Future<void> logout() async {

    await supabase.auth.signOut();
  }

  // CURRENT USER
  User? get currentUser =>
      supabase.auth.currentUser;
}