import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

import 'features/auth/presentation/login_screen.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(

    url:
    'https://uqvkdehaqpfccdyvpmjq.supabase.co',

    anonKey:
    'sb_publishable_gssix1N2rlMovhCfa-UzkA_s01_o_VH',
  );

  runApp(
    const MyApp(),
  );
}

class MyApp
    extends StatelessWidget {

  const MyApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner:
      false,

      scrollBehavior:
      const MaterialScrollBehavior()

          .copyWith(

        dragDevices: {

          PointerDeviceKind.touch,

          PointerDeviceKind.mouse,
        },
      ),

      theme: ThemeData.dark(),

      home: const LoginScreen(),
    );
  }
}