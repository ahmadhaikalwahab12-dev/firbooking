import 'package:flutter/material.dart';
import 'profile.dart';
import 'riwayat_booking.dart';
import 'gedung_a.dart';
import 'gedung_c.dart';
import 'gedung_d.dart';
import 'register_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  String? selectedGedung;
  bool _showSearchResults = false;
  List<Map<String, dynamic>> _searchResults = [];

  // Daftar semua halaman yang bisa dicari
  final List<Map<String, dynamic>> _allPages = [
    {
      'name': 'Gedung A',
      'keywords': ['gedung a', 'a', 'gedung', 'ruangan a'],
      'page': const GedungA(),
    },
    {
      'name': 'Gedung C',
      'keywords': ['gedung c', 'c', 'gedung', 'ruangan c', 'lab iot'],
      'page': const GedungC(),
    },
    {
      'name': 'Gedung D',
      'keywords': ['gedung d', 'd', 'gedung', 'ruangan d', 'lab game'],
      'page': const GedungD(),
    },
    {
      'name': 'Riwayat Booking',
      'keywords': ['riwayat', 'booking', 'history', 'riwayat booking'],
      'page': const RiwayatBooking(),
    },
    {
      'name': 'Profile',
      'keywords': ['profile', 'profil', 'akun', 'user'],
      'page': const ProfilPage(),
    },
    {
      'name': 'Register',
      'keywords': ['register', 'daftar', 'sign up', 'registrasi'],
      'page': null, // Akan menggunakan Navigator.pushNamed
      'route': '/register',
    },
    {
      'name': 'Home',
      'keywords': ['home', 'beranda', 'homepage'],
      'page': const HomePage(),
    },
  ];

  @override
  void dispose() {
    _dateController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  // ================= SEARCH FUNCTION =================
  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _showSearchResults = false;
        _searchResults = [];
      });
      return;
    }

    final lowerQuery = query.toLowerCase();
    final results = _allPages.where((page) {
      return page['keywords'].any((keyword) =>
          keyword.toString().toLowerCase().contains(lowerQuery));
    }).toList();

    setState(() {
      _searchResults = results;
      _showSearchResults = results.isNotEmpty;
    });
  }

  void _navigateToPage(Map<String, dynamic> page) {
    // Tutup search results
    setState(() {
      _showSearchResults = false;
      _searchController.clear();
    });

    // Navigate
    if (page['route'] != null) {
      Navigator.pushNamed(context, page['route']);
    } else if (page['page'] != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => page['page']),
      );
    }
  }

  // ================= DATE PICKER =================
  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2026),
    );

    if (picked != null) {
      _dateController.text = "${picked.month.toString().padLeft(2, '0')}/"
          "${picked.day.toString().padLeft(2, '0')}/"
          "${picked.year}";
    }
  }

  // ================= NAVIGASI GEDUNG =================
  void _goToGedung() {
    if (selectedGedung == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Silakan pilih gedung terlebih dahulu')),
      );
      return;
    }

    if (selectedGedung == "A") {
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const GedungA()));
    } else if (selectedGedung == "C") {
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const GedungC()));
    } else if (selectedGedung == "D") {
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const GedungD()));
    }
  }

  // ================= BUTTON SECTION =================
  Widget _menuButton(String title, IconData icon, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white),
              const SizedBox(width: 10),
              Text(title,
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  // ================= BUILD =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E0),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // ================= HEADER =================
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 40, 16, 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("FIR BOOKING",
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          // SEARCH BAR
                          Container(
                            height: 36,
                            width: 140,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.grey.shade400),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.search,
                                    size: 18, color: Colors.grey.shade600),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: TextField(
                                    controller: _searchController,
                                    onChanged: _performSearch,
                                    style: const TextStyle(fontSize: 13),
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: "Search",
                                      hintStyle: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade500),
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              vertical: 8),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),

                          // PROFILE
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const ProfilPage()),
                              );
                            },
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 2),
                                image: const DecorationImage(
                                  image:
                                      AssetImage("assets/images/profile.png"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ================= GAMBAR UTAMA =================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      "assets/images/paramadina_kampus.png",
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 160,
                          color: Colors.grey.shade300,
                          child: const Center(
                            child: Icon(Icons.image_not_supported,
                                size: 40, color: Colors.grey),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // ================= DESKRIPSI =================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: const Text(
                      "Website FIR Booking adalah sebuah platform digital yang "
                      "dirancang untuk mempermudah proses peminjaman fasilitas "
                      "dan ruangan di lingkungan kampus secara online.",
                      style: TextStyle(fontSize: 12),
                      textAlign: TextAlign.justify,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ================= FORM =================
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      children: [
                        // TANGGAL
                        TextField(
                          controller: _dateController,
                          readOnly: true,
                          onTap: () => _selectDate(context),
                          decoration: const InputDecoration(
                            labelText: "Tanggal Pesan",
                            suffixIcon: Icon(Icons.calendar_today),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // GEDUNG
                        DropdownButtonFormField<String>(
                          value: selectedGedung,
                          decoration:
                              const InputDecoration(labelText: "Gedung"),
                          items: const [
                            DropdownMenuItem(
                                value: "A", child: Text("Gedung A")),
                            DropdownMenuItem(
                                value: "C", child: Text("Gedung C")),
                            DropdownMenuItem(
                                value: "D", child: Text("Gedung D")),
                          ],
                          onChanged: (v) => setState(() {
                            selectedGedung = v;
                          }),
                        ),

                        const SizedBox(height: 12),

                        // CHECK BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: _goToGedung,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFDB739),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                            child: const Text(
                              "Check",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // ================= RIWAYAT =================
                _menuButton(
                  "Riwayat Booking",
                  Icons.history,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RiwayatBooking(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 80),
              ],
            ),
          ),

          // ================= SEARCH RESULTS OVERLAY =================
          if (_showSearchResults)
            Positioned(
              top: 90,
              left: 16,
              right: 16,
              child: Material(
                elevation: 4,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 300),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: _searchResults.length,
                    separatorBuilder: (context, index) => Divider(
                      height: 1,
                      color: Colors.grey.shade200,
                    ),
                    itemBuilder: (context, index) {
                      final result = _searchResults[index];
                      return ListTile(
                        leading: Icon(
                          _getIconForPage(result['name']),
                          color: const Color(0xFFFDB739),
                        ),
                        title: Text(
                          result['name'],
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: Colors.grey,
                        ),
                        onTap: () => _navigateToPage(result),
                      );
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // Helper function untuk mendapatkan icon berdasarkan nama halaman
  IconData _getIconForPage(String pageName) {
    switch (pageName) {
      case 'Gedung A':
      case 'Gedung C':
      case 'Gedung D':
        return Icons.business;
      case 'Riwayat Booking':
        return Icons.history;
      case 'Profile':
        return Icons.person;
      case 'Register':
        return Icons.app_registration;
      case 'Home':
        return Icons.home;
      default:
        return Icons.search;
    }
  }
}