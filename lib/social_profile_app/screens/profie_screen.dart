import 'package:advance_firebase_realtime_apps/social_profile_app/services/follow_service.dart';
import 'package:advance_firebase_realtime_apps/social_profile_app/services/user_service.dart';
import 'package:flutter/material.dart';

class ProfieScreen extends StatelessWidget {
  final String uid;
  final String currentUserId;
  ProfieScreen({super.key, required this.uid, required this.currentUserId});
  UserService _service = UserService();
  FollowService _followService = FollowService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Screen")),
      body: StreamBuilder(
        stream: _service.getUser(uid),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return CircularProgressIndicator();
          var data = snapshot.data!.data() as Map<String, dynamic>;
          return Column(
            children: [
              CircleAvatar(radius: 40),
              Text(data["name"]),
              Text("Followers:${data["followersCount"]}"),
              Text("Following:${data["followingCount"]}"),
              ElevatedButton(
                onPressed: () {
                  _followService.follow(currentUserId, uid);
                },
                child: Text("follow"),
              ),
            ],
          );
        },
      ),
    );
  }
}
