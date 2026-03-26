import 'package:advance_firebase_realtime_apps/posts_app/model/posts_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class PostsProvider extends ChangeNotifier {
  List<PostsModel> posts = [];
  DocumentSnapshot? lastDoc;
  bool isLoading = false;
  bool ismoreLoading = false;
  String selectedCategory = "All";
  String searchText = "";
  String sortby = "date";

  Query buildQuery() {
    Query query = FirebaseFirestore.instance.collection('posts');
    if (selectedCategory != 'All') {
      query = query.where('category', isEqualTo: selectedCategory);
    }
    if (searchText.isNotEmpty) {
      query = query
          .where('title', isGreaterThanOrEqualTo: searchText)
          .where('title', isLessThanOrEqualTo: searchText + '\uf8ff')
          .orderBy('title');
    } else {
      if (sortby == 'likes') {
        query = query.orderBy('likes', descending: true);
      } else {
        query = query.orderBy('timestamp', descending: true);
      }
    }

    return query.limit(3);
  }

  Future<void> fetchPosts() async {
    isLoading = true;
    notifyListeners();

    QuerySnapshot snapshot = await buildQuery().get();

    if (snapshot.docs.isNotEmpty) {
      lastDoc = snapshot.docs.last;
    }

    posts = snapshot.docs
        .map(
          (doc) =>
              PostsModel.fromMap(doc.data() as Map<String, dynamic>, doc.id),
        )
        .toList();

    isLoading = false;
    notifyListeners();
  }

  Future<void> loadMore() async {
    if (ismoreLoading || lastDoc == null) return;

    ismoreLoading = true;
    notifyListeners();

    Query query = buildQuery().startAfterDocument(lastDoc!);
    QuerySnapshot snapshot = await query.get();

    if (snapshot.docs.isNotEmpty) {
      lastDoc = snapshot.docs.last;
      posts.addAll(
        snapshot.docs.map(
          (doc) =>
              PostsModel.fromMap(doc.data() as Map<String, dynamic>, doc.id),
        ),
      );
    }

    ismoreLoading = false;
    notifyListeners();
  }

  void applyFilters() {
    lastDoc = null;
    posts.clear();
    fetchPosts();
  }
}
