class AppUser {
  final String uid;
  final String name;
  final int age;
  final String bio;
  final String photoUrl;

  AppUser({
    required this.uid,
    required this.name,
    required this.age,
    required this.bio,
    required this.photoUrl,
  });

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      age: map['age'] ?? 18,
      bio: map['bio'] ?? '',
      photoUrl: map['photoUrl'] ?? '',
    );
  }
}