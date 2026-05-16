class AppUser {
  final String uid;
  final String email;
  final String name;
  final int age;
  final String bio;
  final List<String> photos;
  final int coins;
  final bool isVip;

  AppUser({
    required this.uid,
    required this.email,
    required this.name,
    required this.age,
    required this.bio,
    required this.photos,
    required this.coins,
    required this.isVip,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'age': age,
      'bio': bio,
      'photos': photos,
      'coins': coins,
      'isVip': isVip,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      age: map['age'] ?? 18,
      bio: map['bio'] ?? '',
      photos: List<String>.from(map['photos'] ?? []),
      coins: map['coins'] ?? 0,
      isVip: map['isVip'] ?? false,
    );
  }
}