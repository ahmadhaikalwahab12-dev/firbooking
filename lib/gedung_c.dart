import 'package:flutter/material.dart';
import 'detail_ruangan.dart';

class GedungC extends StatelessWidget {
  const GedungC({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF3E0),
      body: Column(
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
                    const SizedBox(width: 3),
                    const Text(
                      'FIR BOOKING',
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
                            child: Icon(Icons.search, size: 18, color: Colors.grey.shade600),
                          ),
                          Expanded(
                            child: TextField(
                              style: const TextStyle(fontSize: 13),
                              decoration: InputDecoration(
                                hintText: 'Search',
                                hintStyle: TextStyle(fontSize: 15, color: Colors.grey.shade500),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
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

          // Campus Image
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/images/paramadina_kampus.png',
                width: double.infinity,
                height: 150,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 150,
                    color: Colors.grey.shade300,
                    child: const Center(
                      child: Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Detail Ruangan Title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey.shade400),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'Detail Ruangan',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Gedung C Label
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.orange.shade400,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Text(
                'Gedung C',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Room Grid
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                  children: [
                    _buildRoomCard(
                      'Kelas C1.01',
                      'Lantai 1',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C1.02',
                      'Lantai 1',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C1.03',
                      'Lantai 1',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C1.04',
                      'Lantai 1',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C1.05',
                      'Lantai 1',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C1.06',
                      'Lantai 1',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C2.07',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C2.08',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C2.09',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C2.10',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C2.11',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                    _buildRoomCard(
                      'Kelas C2.12',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C2.13',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C2.14',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C2.15',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C2.16',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C2.17',
                      'Lantai 2',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Lab IoT',
                      'Lantai 2',
                      'assets/images/lab_iot.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.18',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.19',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.20',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.21',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.22',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.23',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.24',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.25',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.26',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.27',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                     _buildRoomCard(
                      'Kelas C3.28',
                      'Lantai 3',
                      'assets/images/ruangan_kls1.png',
                      context,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildRoomCard(String roomName, String location, String imagePath, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailRuangan(
              roomName: roomName,
              buildingName: 'Gedung C',
              floor: location,
              capacity: '250',
              imagePath: imagePath,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Room Image
            Expanded(
              flex: 5,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                child: Image.asset(
                  imagePath,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey.shade200,
                      child: Center(
                        child: Icon(Icons.meeting_room, size: 35, color: Colors.grey.shade400),
                      ),
                    );
                  },
                ),
              ),
            ),

            // Room Info
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          roomName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          location,
                          style: TextStyle(
                            fontSize: 9,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: const Text(
                            'Booked',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: const Text(
                            'Available',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}