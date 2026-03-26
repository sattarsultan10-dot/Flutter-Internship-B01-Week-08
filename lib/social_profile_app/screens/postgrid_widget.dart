import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class PostgridWidget extends StatelessWidget {
  final String uid;
  const PostgridWidget({super.key, required this.uid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection("posts")
            .where("userId", isEqualTo: uid)
            .snapshots(),
        builder: (context, snapshots) {
          if (!snapshots.hasData) return CircularProgressIndicator();
          return GridView.builder(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
            itemCount: snapshots.data!.docs.length,
            itemBuilder: (context, index) {
              var post = snapshots.data!.docs[index];
              return Image.network(post["imageUrl"], fit: BoxFit.cover);
            },
          );
        },
      ),
    );
  }
}
