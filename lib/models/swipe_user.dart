class SwipeUser {
  final String uid;
  final String name;
  final int age;
  final String bio;
  final List<String> photos;

  SwipeUser({
    required this.uid,
    required this.name,
    required this.age,
    required this.bio,
    required this.photos,
  });

  factory SwipeUser.fromMap(Map<String, dynamic> map) {
    return SwipeUser(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      age: map['age'] ?? 18,
      bio: map['bio'] ?? '',
      photos: List<String>.from(map['photos'] ?? []),
    );
  }
}