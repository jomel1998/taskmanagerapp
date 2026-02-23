import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskmanagerapp/features/auth/presentation/providers/auth_provider.dart';
import 'package:taskmanagerapp/features/auth/presentation/providers/auth_state_notifier.dart';


class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  AuthState get authState => ref.watch(authNotifierProvider);

  bool isLoading = false;
  String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",

              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
              ),
            ),

            const SizedBox(height: 20),

            if (errorMessage != null)
              Text(
                errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),

            const SizedBox(height: 10),
            if (authState.error != null)
  Text(
    authState.error!,
    style: const TextStyle(color: Colors.red),
  ),

            ElevatedButton(
  onPressed: authState.isLoading
      ? null
      : () {
          ref.read(authNotifierProvider.notifier).login(
                emailController.text.trim(),
                passwordController.text.trim(),
              );
        },
  child: authState.isLoading
      ? const CircularProgressIndicator()
      : const Text("Login"),
),
          ],
        ),
      ),
    );
  }
}

 