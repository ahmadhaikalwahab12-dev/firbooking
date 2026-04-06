import 'package:flutter/material.dart';

class DetailRuangan extends StatefulWidget {
  final String roomName;
  final String buildingName;
  final String floor;
  final String capacity;
  final String imagePath;

  const DetailRuangan({
    Key? key,
    required this.roomName,
    required this.buildingName,
    required this.floor,
    required this.capacity,
    required this.imagePath,
  }) : super(key: key);

  @override
  State<DetailRuangan> createState() => _DetailRuanganState();
}

class _DetailRuanganState extends State<DetailRuangan> {
  // Fungsi untuk mendapatkan kapasitas berdasarkan nama ruangan
  String _getCapacity() {
    String roomLower = widget.roomName.toLowerCase();

    // Gedung A
    if (roomLower.contains('aula') && roomLower.contains('nur')) {
      return '600';
    } else if (roomLower.contains('toledo')) {
      return '70';
    } else if (roomLower.contains('firmansyah') ||
        roomLower.contains('firmasnyah')) {
      return '60';
    } else if (roomLower.contains('pameran')) {
      return '30';
    }

    // Gedung C
    else if (roomLower.contains('lab') && roomLower.contains('iot')) {
      return '22';
    }

    // Gedung D
    else if (roomLower.contains('lab') && roomLower.contains('game')) {
      return '30';
    }

    // Ruangan kelas default
    else if (roomLower.contains('kelas') ||
        roomLower.contains('a2') ||
        roomLower.contains('a3') ||
        roomLower.contains('c1') ||
        roomLower.contains('c2') ||
        roomLower.contains('c3')) {
      return '30';
    }

    // Default untuk ruangan lain di Gedung D
    else if (widget.buildingName.toLowerCase().contains('d')) {
      return '50';
    }

    return '30'; // Default
  }

  // Fungsi untuk mendapatkan gambar berdasarkan nama ruangan
  String _getImagePath() {
    String roomLower = widget.roomName.toLowerCase();

    if (roomLower.contains('aula') && roomLower.contains('nur')) {
      return 'assets/images/Aula.png';
    } else if (roomLower.contains('toledo')) {
      return 'assets/images/toledo.png';
    } else if (roomLower.contains('firmansyah') ||
        roomLower.contains('firmasnyah')) {
      return 'assets/images/toledo.png';
    } else if (roomLower.contains('pameran')) {
      return 'assets/images/ruangan_kls1.png';
    } else if (roomLower.contains('lab') && roomLower.contains('iot')) {
      return 'assets/images/lab_iot.png';
    } else if (roomLower.contains('lab') && roomLower.contains('game')) {
      return 'assets/images/lab_Game.png';
    } else {
      return 'assets/images/ruangan_kls1.png'; // Default kelas
    }
  }

  // Fungsi untuk mendapatkan fasilitas berdasarkan tipe ruangan
  List<Map<String, String>> _getFacilities() {
    String roomLower = widget.roomName.toLowerCase();

    // Aula - Fasilitas lengkap
    if (roomLower.contains('aula')) {
      return [
        {'icon': 'assets/images/Ac.png', 'label': 'AC'},
        {'icon': 'assets/images/LCD.png', 'label': 'LCD PROJECTOR'},
        {'icon': 'assets/images/Wifi.png', 'label': 'WIFI'},
        {'icon': 'assets/images/Meja.png', 'label': 'MEJA'},
        {'icon': 'assets/images/Kursi.png', 'label': 'KURSI'},
      ];
    }

    // Ruang Toledo & Firmansyah - Fasilitas meeting
    else if (roomLower.contains('toledo') ||
        roomLower.contains('firmansyah') ||
        roomLower.contains('firmasnyah') ||
        roomLower.contains('pameran')) {
      return [
        {'icon': 'assets/images/Ac.png', 'label': 'AC'},
        {'icon': 'assets/images/LCD.png', 'label': 'LCD PROJECTOR'},
        {'icon': 'assets/images/Wifi.png', 'label': 'WIFI'},
        {'icon': 'assets/images/Meja.png', 'label': 'MEJA'},
        {'icon': 'assets/images/Kursi.png', 'label': 'KURSI'},
      ];
    }

    // Lab - Fasilitas laboratorium
    else if (roomLower.contains('lab')) {
      return [
        {'icon': 'assets/images/Ac.png', 'label': 'AC'},
        {'icon': 'assets/images/LCD.png', 'label': 'LCD'},
        {'icon': 'assets/images/Wifi.png', 'label': 'WIFI'},
        {'icon': 'assets/images/Meja.png', 'label': 'KOMPUTER'},
        {'icon': 'assets/images/Kursi.png', 'label': 'KURSI'},
      ];
    }

    // Kelas - Fasilitas standar
    else {
      return [
        {'icon': 'assets/images/Ac.png', 'label': 'AC'},
        {'icon': 'assets/images/LCD.png', 'label': 'LCD'},
        {'icon': 'assets/images/Wifi.png', 'label': 'WIFI'},
        {'icon': 'assets/images/Meja.png', 'label': 'MEJA'},
        {'icon': 'assets/images/Kursi.png', 'label': 'KURSI'},
      ];
    }
  }

  // Data jadwal booking dengan status
  List<Map<String, dynamic>> _getSchedules() {
    return [
      {'date': '11-12-2025', 'start': '08.00', 'end': '10.00', 'booked': true},
      {'date': '11-12-2025', 'start': '10.00', 'end': '12.00', 'booked': false},
      {'date': '11-12-2025', 'start': '13.00', 'end': '15.00', 'booked': true},
      {'date': '11-12-2025', 'start': '15.00', 'end': '17.00', 'booked': false},
      {'date': '12-12-2025', 'start': '08.00', 'end': '10.00', 'booked': false},
      {'date': '12-12-2025', 'start': '10.00', 'end': '12.00', 'booked': true},
      {'date': '12-12-2025', 'start': '13.00', 'end': '15.00', 'booked': false},
      {'date': '12-12-2025', 'start': '15.00', 'end': '17.00', 'booked': true},
      {'date': '13-12-2025', 'start': '08.00', 'end': '10.00', 'booked': true},
      {'date': '13-12-2025', 'start': '10.00', 'end': '12.00', 'booked': false},
      {'date': '13-12-2025', 'start': '13.00', 'end': '15.00', 'booked': false},
      {'date': '13-12-2025', 'start': '15.00', 'end': '17.00', 'booked': true},
    ];
  }

  @override
  Widget build(BuildContext context) {
    // Gunakan fungsi untuk mendapatkan data dinamis
    final actualCapacity = _getCapacity();
    final actualImagePath = _getImagePath();
    final facilities = _getFacilities();
    final schedules = _getSchedules();

    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E0),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              color: const Color(0xFFFAF3E0),
              padding: const EdgeInsets.fromLTRB(16, 40, 16, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      // Back Icon
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          child: Icon(
                            Icons.arrow_back_ios,
                            size: 20,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Detail Ruangan',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        width: 140,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 10),
                              child: Icon(Icons.search,
                                  size: 18, color: Colors.grey.shade600),
                            ),
                            Expanded(
                              child: TextField(
                                style: const TextStyle(fontSize: 13),
                                decoration: InputDecoration(
                                  hintText: 'Search',
                                  hintStyle: TextStyle(
                                      fontSize: 12, color: Colors.grey.shade500),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 8),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/profile');
                        },
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/profile.png'),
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

            // Room Image - Gunakan gambar dinamis
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  actualImagePath,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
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
            const SizedBox(height: 16),

            // Booking Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/form_peminjaman');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFDB739),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    'Booking',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),

            // Deskripsi Ruangan Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Deskripsi Ruangan',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoItem('Nama Ruangan', widget.roomName),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildInfoItem('Gedung', widget.buildingName),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoItem('Lantai', widget.floor),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child:
                              _buildInfoItem('Kapasitas', '$actualCapacity Orang'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Facilities Section - Gunakan fasilitas dinamis
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Text(
                      'Fasilitas',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: facilities.map((facility) {
                      return _buildFacilityIcon(
                        facility['icon']!,
                        facility['label']!,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Jadwal Booking Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Jadwal Booking',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _buildLegend(Colors.red, 'Sudah Dibooking'),
                      const SizedBox(width: 16),
                      _buildLegend(Colors.green, 'Tersedia'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Booking Schedule Table
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  children: [
                    // Table Header
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFDB739),
                        borderRadius:
                            const BorderRadius.vertical(top: Radius.circular(6)),
                      ),
                      child: Row(
                        children: [
                          _buildTableHeader('Tanggal', flex: 2),
                          _buildTableHeader('Jam Mulai', flex: 2),
                          _buildTableHeader('Jam Selesai', flex: 2),
                          _buildTableHeader('Status', flex: 2),
                        ],
                      ),
                    ),
                    // Table Rows
                    ...schedules.map((schedule) {
                      return _buildTableRow(
                        schedule['date']!,
                        schedule['start']!,
                        schedule['end']!,
                        schedule['booked']!,
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildFacilityIcon(String imagePath, String label) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Image.asset(
            imagePath,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.image_not_supported,
                  size: 20, color: Colors.grey.shade400);
            },
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildTableHeader(String title, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildTableRow(
      String date, String start, String end, bool isBooked) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          _buildTableCell(date, flex: 2),
          _buildTableCell(start, flex: 2),
          _buildTableCell(end, flex: 2),
          _buildStatusCell(isBooked, flex: 2),
        ],
      ),
    );
  }

  Widget _buildTableCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 10,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildStatusCell(bool isBooked, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: isBooked ? Colors.red : Colors.green,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              isBooked ? 'Booked' : 'Available',
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}