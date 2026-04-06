import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({Key? key}) : super(key: key);

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _nimController = TextEditingController();
  final _prodiController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool isLoading = false;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _nimController.dispose();
    _prodiController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim().toLowerCase();
    final nim = _nimController.text.trim();
    final prodi = _prodiController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    if ([username, email, nim, prodi, password, confirmPassword]
        .any((e) => e.isEmpty)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Semua field wajib diisi')));
      return;
    }

    if (password != confirmPassword) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Password tidak cocok')));
      return;
    }

    setState(() => isLoading = true);

    try {
      final cred = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      final uid = cred.user!.uid;

      await cred.user!.updateDisplayName(username);

      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'uid': uid,
        'username': username,
        'email': email,
        'nim': nim,
        'prodi': prodi,
        'photoUrl': '',
        'role': 'user',
        'createdAt': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Registrasi berhasil')));

      Navigator.pop(context);
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message ?? 'Register gagal')));
    } finally {
      setState(() => isLoading = false);
    }
  }

  Widget _input(TextEditingController c, String h, {bool o = false}) {
    return TextField(
      controller: c,
      obscureText: o,
      decoration: InputDecoration(
        hintText: h,
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            const SizedBox(height: 60),
            _input(_usernameController, 'USERNAME'),
            const SizedBox(height: 12),
            _input(_emailController, 'EMAIL'),
            const SizedBox(height: 12),
            _input(_nimController, 'NIM'),
            const SizedBox(height: 12),
            _input(_prodiController, 'PRODI'),
            const SizedBox(height: 12),
            _input(_passwordController, 'PASSWORD', o: true),
            const SizedBox(height: 12),
            _input(_confirmPasswordController, 'CONFIRM PASSWORD', o: true),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: isLoading ? null : _handleRegister,
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text('REGISTER'),
            )
          ],
        ),
      ),
    );
  }
}
