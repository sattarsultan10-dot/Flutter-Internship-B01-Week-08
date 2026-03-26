class PostsModel {
  final String id;
  final String title;
  final String category;
  final DateTime timestamp;
  final int likes;
  PostsModel({
    required this.id,
    required this.title,
    required this.category,
    required this.timestamp,
    required this.likes,
  });
  factory PostsModel.fromMap(Map<String, dynamic> data, String id) {
    return PostsModel(
      id: id,
      title: data['title'] ?? "",
      category: data['category'] ?? "",
      timestamp: data['timestamp'].toDate(),
      likes: data['likes'] ?? 0,
    );
  }
}
