import 'package:advance_firebase_realtime_apps/firebase_options.dart';
import 'package:advance_firebase_realtime_apps/social_profile_app/screens/profie_screen.dart';
import 'package:advance_firebase_realtime_apps/social_profile_app/screens/signup_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: AuthWrapper(), debugShowCheckedModeBanner: false);
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return ProfieScreen(
            uid: snapshot.data!.uid,
            currentUserId: snapshot.data!.uid,
          );
        }
        return SignupScreen();
      },
    );
  }
}
