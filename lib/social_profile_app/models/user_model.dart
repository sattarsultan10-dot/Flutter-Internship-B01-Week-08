class UserModel {
  final String uid;
  final String name;
  final String email;
  final String photourl;
  final String bio;
  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.photourl,
    required this.bio,
  });
  Map<String, dynamic> tomap() {
    return {
      "uid": uid,
      "name": name,
      "email": email,
      "photourl": photourl,
      "bio": bio,
      "followersCount": 0,
      "followingCount": 0,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      name: map['name'],
      email: map['email'],
      photourl: map['photourl'],
      bio: map['bio'],
    );
  }
}
