import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  /// 📤 Upload profile image → Supabase Storage → Save URL in Firestore
  Future<void> uploadProfileImage(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final picker = ImagePicker();
    final XFile? pickedImage =
        await picker.pickImage(source: ImageSource.gallery);

    if (pickedImage == null) return;

    final File imageFile = File(pickedImage.path);
    final supabase = Supabase.instance.client;

    try {
      /// 🔐 Use Firebase UID as image name
      final String filePath = '${user.uid}.jpg';

      /// ⬆️ Upload to Supabase bucket
      await supabase.storage
          .from('Image') // 🔹 bucket name
          .upload(filePath, imageFile, fileOptions: const FileOptions(upsert: true));

      /// 🌍 Get public image URL
      final imageUrl =
          supabase.storage.from('Image').getPublicUrl(filePath);

      /// 💾 Save image URL in Firestore
      await FirebaseFirestore.instance
          .collection('ProfileUserData')
          .doc(user.uid)
          .update({
        'profileImageUrl': imageUrl,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Image upload failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),

      /// 🔝 TOP BAR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "Your Profile",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),

      /// 🔥 FIRESTORE USER DATA
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('ProfileUserData')
            .doc(user!.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data!.data()!;
          final String name = data['name'] ?? '';
          final String surname = data['surname'] ?? '';
          final String? profileImageUrl = data['profileImageUrl'];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 👤 PROFILE HEADER
                Row(
                  children: [
                    /// 📸 Profile Image
                    GestureDetector(
                      onTap: () => uploadProfileImage(context),
                      child: Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 34,
                            backgroundColor: Colors.grey.shade200,
                            backgroundImage: profileImageUrl != null
                                ? NetworkImage(profileImageUrl)
                                : const AssetImage(
                                        'assets/profile_placeholder.png')
                                    as ImageProvider,
                          ),
                          Container(
                            padding: const EdgeInsets.all(5),
                            decoration: const BoxDecoration(
                              color: Color(0xFF3F51F3),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              size: 14,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 14),

                    /// 👤 Name + Email
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$name $surname",
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          user.email ?? "",
                          style: const TextStyle(
                              fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                /// 🔹 TABS (UI only)
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: const [
                      Expanded(
                        child: Center(
                          child: Text(
                            "Activity",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3F51F3)),
                          ),
                        ),
                      ),
                      Expanded(child: Center(child: Text("Friends"))),
                      Expanded(child: Center(child: Text("Achievements"))),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


