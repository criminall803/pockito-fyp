import 'package:flutter/material.dart';

import '../../../core/app_colors.dart';

import '../services/auth_service.dart';
import 'signup_screen.dart';
import '../../navigation/presentation/main_navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() =>
      _LoginScreenState();
}

class _LoginScreenState
    extends State<LoginScreen> {

  final AuthService authService =
  AuthService();

  final TextEditingController
  emailController =
  TextEditingController();

  final TextEditingController
  passwordController =
  TextEditingController();

  bool isLoading = false;

  Future<void> login() async {

    setState(() {
      isLoading = true;
    });

    final result =
    await authService.login(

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

      body: Center(
        child: SingleChildScrollView(

          padding:
          const EdgeInsets.all(24),

          child: Column(
            children: [

              const Icon(
                Icons.account_balance_wallet,
                size: 90,
                color: AppColors.primary,
              ),

              const SizedBox(height: 20),

              const Text(
                "Pockito",

                style: TextStyle(
                  fontSize: 34,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 50),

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
                      : login,

                  child: isLoading

                      ? const CircularProgressIndicator()

                      : const Text(
                    "Login",
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                mainAxisAlignment:
                MainAxisAlignment.center,

                children: [

                  const Text(
                    "Don't have an account?",
                  ),

                  TextButton(
                    onPressed: () {

                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) =>
                          const SignupScreen(),
                        ),
                      );
                    },

                    child: const Text(
                      "Sign Up",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}