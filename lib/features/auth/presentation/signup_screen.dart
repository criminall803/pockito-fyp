import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';

import '../services/auth_service.dart';
import '../../navigation/presentation/main_navigation_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {

  final AuthService authService =
  AuthService();

  final TextEditingController
  usernameController =
  TextEditingController();

  final TextEditingController
  emailController =
  TextEditingController();

  final TextEditingController
  passwordController =
  TextEditingController();

  bool isLoading = false;

  Future<void> signUp() async {

    setState(() {
      isLoading = true;
    });

    final result =
    await authService.signUp(

      username:
      usernameController.text.trim(),

      email:
      emailController.text.trim(),

      password:
      passwordController.text.trim(),
    );

    setState(() {
      isLoading = false;
    });

    if (result == null) {

      if (!mounted) return;

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(
          builder: (_) => MainNavigationScreen(),
        ),
      );

    } else {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(result),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(),

      body: Center(
        child: SingleChildScrollView(

          padding:
          const EdgeInsets.all(24),

          child: Column(
            children: [

              const Icon(
                Icons.person_add,
                size: 90,
                color: AppColors.primary,
              ),

              const SizedBox(height: 20),

              const Text(
                "Create Account",

                style: TextStyle(
                  fontSize: 32,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              TextField(
                controller:
                usernameController,

                decoration:
                const InputDecoration(
                  hintText: "Username",
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller:
                emailController,

                decoration:
                const InputDecoration(
                  hintText: "Email",
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller:
                passwordController,

                obscureText: true,

                decoration:
                const InputDecoration(
                  hintText: "Password",
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  onPressed:
                  isLoading
                      ? null
                      : signUp,

                  child: isLoading

                      ? const CircularProgressIndicator()

                      : const Text(
                    "Create Account",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}