import 'package:advance_firebase_realtime_apps/firebase_options.dart';
import 'package:advance_firebase_realtime_apps/posts_app/page/main_page.dart';
import 'package:advance_firebase_realtime_apps/posts_app/provider/posts_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    ChangeNotifierProvider(create: (_) => PostsProvider(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Post App",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainPage(),
    );
  }
}
