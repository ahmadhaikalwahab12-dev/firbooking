import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_page.dart';

class FormPeminjamanPage extends StatefulWidget {
  const FormPeminjamanPage({super.key});

  @override
  State<FormPeminjamanPage> createState() => _FormPeminjamanPageState();
}

class _FormPeminjamanPageState extends State<FormPeminjamanPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController = TextEditingController();
  final TextEditingController prodiController = TextEditingController();
  final TextEditingController ruanganController = TextEditingController();
  final TextEditingController tanggalController = TextEditingController();
  final TextEditingController selesaiController = TextEditingController();
  final TextEditingController deskripsiController = TextEditingController();

  // =====================================================
  // SIMPAN BOOKING KE FIRESTORE
  Future<void> simpanBooking() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      showFailedPopup("User belum login");
      return;
    }

    await FirebaseFirestore.instance.collection('bookings').add({
      'userId': user.uid,
      'nama': namaController.text,
      'nim': nimController.text,
      'prodi': prodiController.text,
      'ruangan': ruanganController.text,
      'tanggalMulai': tanggalController.text,
      'tanggalSelesai': selesaiController.text,
      'deskripsi': deskripsiController.text,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // =====================================================
  // POPUP BERHASIL
  void showSuccessPopup() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: const Text(
          "Booking Berhasil!",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            detailItem("Nama", namaController.text),
            detailItem("NIM", nimController.text),
            detailItem("Prodi", prodiController.text),
            detailItem("Ruangan", ruanganController.text),
            detailItem("Tanggal Mulai", tanggalController.text),
            detailItem("Selesai", selesaiController.text),
            detailItem("Deskripsi", deskripsiController.text),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomePage()),
              );
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  Widget detailItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text("$title : $value"),
    );
  }

  // =====================================================
  // POPUP GAGAL
  void showFailedPopup(String reason) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          "Booking Gagal",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        content: Text(reason),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Mengerti"),
          )
        ],
      ),
    );
  }

  // =====================================================
  // LOGIC BOOKING
  Future<void> handleBooking() async {
    if (namaController.text.isEmpty ||
        nimController.text.isEmpty ||
        prodiController.text.isEmpty ||
        ruanganController.text.isEmpty ||
        tanggalController.text.isEmpty ||
        selesaiController.text.isEmpty ||
        deskripsiController.text.isEmpty) {
      showFailedPopup("Harap isi semua data terlebih dahulu.");
      return;
    }

    String ruang = ruanganController.text.toLowerCase();

    // SIMULASI RUANGAN FULL
    if (ruang.contains("auditorium") || ruang.contains("c1.2")) {
      showFailedPopup(
        "Ruangan '${ruanganController.text}' sudah dibooking.",
      );
      return;
    }

    try {
      await simpanBooking();
      showSuccessPopup();
    } catch (e) {
      showFailedPopup("Gagal menyimpan booking");
    }
  }

  // =====================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1E3),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Padding(
                padding: const EdgeInsets.only(left: 16, top: 10),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios, size: 20),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "Form Pinjam Ruangan",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // FORM
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _inputField("Nama Mahasiswa :", namaController),
                    _inputField("NIM Mahasiswa :", nimController),
                    _inputField("Program Studi :", prodiController),
                    _inputField("Nama Ruangan :", ruanganController),
                    _inputField("Tanggal Peminjaman :", tanggalController),
                    _inputField("Tanggal & Waktu Selesai :", selesaiController),
                    _inputField("Deskripsi Kegiatan :", deskripsiController,
                        maxLines: 4),

                    const SizedBox(height: 24),

                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: handleBooking,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF0B645),
                        ),
                        child: const Text(
                          "Booking",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  Widget _inputField(
    String title,
    TextEditingController controller, {
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFFEDE6D8),
            borderRadius: BorderRadius.circular(5),
          ),
          child: TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(12),
            ),
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}
