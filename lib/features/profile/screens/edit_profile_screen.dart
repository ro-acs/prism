import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../../models/user_model.dart';
import '../../../services/storage/storage_service.dart';
import '../../../services/user/user_service.dart';

class EditProfileScreen extends StatefulWidget {
  final AppUser user;

  const EditProfileScreen({
    super.key,
    required this.user,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final UserService _userService = UserService();
  final StorageService _storageService = StorageService();

  late AppUser user;

  late TextEditingController nameController;
  late TextEditingController bioController;
  late TextEditingController ageController;

  bool loading = false;
  bool uploadingPhoto = false;

  @override
  void initState() {
    super.initState();

    user = widget.user;

    nameController = TextEditingController(text: user.name);
    bioController = TextEditingController(text: user.bio);
    ageController = TextEditingController(text: user.age.toString());
  }

  Future<void> uploadPhoto() async {
    setState(() => uploadingPhoto = true);

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;

      final photoUrl =
          await _storageService.pickAndUploadImage(uid);

      if (photoUrl != null) {
        setState(() {
          user.photos.add(photoUrl);
        });
      }
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() => uploadingPhoto = false);
  }

  Future<void> removePhoto(String photoUrl) async {
    setState(() {
      user.photos.remove(photoUrl);
    });
  }

  Future<void> saveProfile() async {
    setState(() => loading = true);

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;

      await _userService.updateUserProfile(uid, {
        'name': nameController.text.trim(),
        'bio': bioController.text.trim(),
        'age': int.tryParse(ageController.text.trim()) ?? user.age,
        'photos': user.photos,
      });

      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() => loading = false);
  }

  Widget buildPhotoItem(String photoUrl) {
    return Stack(
      children: [
        Container(
          width: 90,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: NetworkImage(photoUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),

        Positioned(
          top: 4,
          right: 16,
          child: GestureDetector(
            onTap: () => removePhoto(photoUrl),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.black54,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.close,
                size: 16,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildAddPhotoButton() {
    return GestureDetector(
      onTap: uploadingPhoto ? null : uploadPhoto,
      child: Container(
        width: 90,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.pink,
          borderRadius: BorderRadius.circular(16),
        ),
        child: uploadingPhoto
            ? const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              )
            : const Icon(
                Icons.add_a_photo,
                color: Colors.white,
                size: 30,
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        title: const Text("Edit Profile"),
        backgroundColor: Colors.black,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Photos",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ...user.photos.map(buildPhotoItem),
                    buildAddPhotoButton(),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: nameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Name",
                  labelStyle:
                      const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: ageController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Age",
                  labelStyle:
                      const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: bioController,
                maxLines: 5,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Bio",
                  labelStyle:
                      const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.grey[900],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: loading ? null : saveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: loading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          "Save Profile",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}