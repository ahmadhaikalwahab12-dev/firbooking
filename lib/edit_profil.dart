// edit_profil.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

class EditProfilPage extends StatefulWidget {
  final String nama;
  final String nim;
  final String prodi;
  final String? photoUrl;

  const EditProfilPage({
    Key? key,
    required this.nama,
    required this.nim,
    required this.prodi,
    this.photoUrl,
  }) : super(key: key);

  @override
  State<EditProfilPage> createState() => _EditProfilPageState();
}

class _EditProfilPageState extends State<EditProfilPage> {
  late TextEditingController _namaController;
  late TextEditingController _nimController;
  late TextEditingController _prodiController;

  File? _imageFile;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.nama);
    _nimController = TextEditingController(text: widget.nim);
    _prodiController = TextEditingController(text: widget.prodi);
  }

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    _prodiController.dispose();
    super.dispose();
  }

  // ==========================
  // 📸 PICK IMAGE
  // ==========================
  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (picked != null) {
      setState(() {
        _imageFile = File(picked.path);
      });
    }
  }

  // ==========================
  // 🖼 IMAGE PROVIDER (FIX ERROR)
  // ==========================
  ImageProvider? _getProfileImage() {
    if (_imageFile != null) {
      return FileImage(_imageFile!);
    }
    if (widget.photoUrl != null && widget.photoUrl!.isNotEmpty) {
      return NetworkImage(widget.photoUrl!);
    }
    return null;
  }

  // ==========================
  // 💾 SAVE PROFILE
  // ==========================
  Future<void> _handleKonfirmasi() async {
    if (_namaController.text.isEmpty ||
        _nimController.text.isEmpty ||
        _prodiController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field harus diisi')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final user = FirebaseAuth.instance.currentUser!;
      final uid = user.uid;

      String? photoUrl = widget.photoUrl;

      // 📤 UPLOAD FOTO
      if (_imageFile != null) {
        final ref = FirebaseStorage.instance
            .ref()
            .child('profile_photos')
            .child('$uid.jpg');

        await ref.putFile(_imageFile!);
        photoUrl = await ref.getDownloadURL();

        await user.updatePhotoURL(photoUrl);
      }

      // 🔥 UPDATE FIRESTORE
      await FirebaseFirestore.instance.collection('users').doc(uid).update({
        'nama': _namaController.text.trim(),
        'nim': _nimController.text.trim(),
        'prodi': _prodiController.text.trim(),
        'photoUrl': photoUrl,
      });

      Navigator.pop(context, true);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profil berhasil diperbarui')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan profil: $e')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  // ==========================
  // UI
  // ==========================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E0),
      appBar: AppBar(
        title: const Text('Edit Profil'),
        backgroundColor: const Color(0xFFFDB739),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 55,
                backgroundColor: Colors.grey[300],
                backgroundImage: _getProfileImage(),
                child: _getProfileImage() == null
                    ? const Icon(Icons.camera_alt, size: 30)
                    : null,
              ),
            ),
            const SizedBox(height: 24),

            _buildField('Nama', _namaController),
            const SizedBox(height: 12),
            _buildField('NIM', _nimController),
            const SizedBox(height: 12),
            _buildField('Prodi', _prodiController),
            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 45,
              child: ElevatedButton(
                onPressed: isLoading ? null : _handleKonfirmasi,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4E157),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[200],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
