import 'package:advance_firebase_realtime_apps/social_profile_app/models/user_model.dart';
import 'package:advance_firebase_realtime_apps/social_profile_app/services/auth_services.dart';
import 'package:advance_firebase_realtime_apps/social_profile_app/services/user_service.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  AuthServices _services = AuthServices();
  UserService _userService = UserService();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SignUp")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                hintText: "Enter your name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                hintText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () async {
                final user = await _services.signup(
                  emailController.text,
                  passwordController.text,
                );
                if (user != null) {
                  final profile = UserModel(
                    uid: user.uid,
                    name: nameController.text,
                    email: emailController.text,
                    photourl: "",
                    bio: "",
                  );
                  await _userService.createProfile(profile);
                }
              },
              child: Text("SignUp"),
            ),
          ],
        ),
      ),
    );
  }
}
