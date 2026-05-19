import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;

Future<void> testConnection() async {

  final response =
  await supabase.from('test').select();

  print(response);
}