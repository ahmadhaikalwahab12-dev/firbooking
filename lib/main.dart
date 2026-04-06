import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// AUTH
import 'login_page.dart';
import 'register_page.dart';

// USER
import 'profile.dart';
import 'edit_profil.dart';

// MAIN FEATURE
import 'home_page.dart';
import 'gedung_a.dart';
import 'gedung_c.dart';
import 'gedung_d.dart';
import 'detail_ruangan.dart';
import 'form_peminjaman.dart';
import 'riwayat_booking.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  title: 'Universitas Paramadina',
  debugShowCheckedModeBanner: false,
  theme: ThemeData(
    primarySwatch: Colors.blue,
  ),

  initialRoute: '/',

  routes: {
    '/': (context) => const LoginPage(),
    '/login': (context) => const LoginPage(),
    '/register': (context) => const RegisterPage(),
    '/home': (context) => const HomePage(),

    '/profile': (context) => const ProfilPage(),
    '/edit_profil': (context) => const EditProfilPage(
          nama: '',
          nim: '',
          prodi: '',
        ),

    '/gedung_a': (context) => const GedungA(),
    '/gedung_c': (context) => const GedungC(),
    '/gedung_d': (context) => const GedungD(),

    '/form_peminjaman': (context) => const FormPeminjamanPage(),
    '/riwayat_booking': (context) => const RiwayatBooking(),
  },

  onGenerateRoute: (settings) {
    if (settings.name == '/detail_ruangan') {
      final args = settings.arguments as Map<String, dynamic>?;

      return MaterialPageRoute(
        builder: (context) => DetailRuangan(
          roomName: args?['roomName'] ?? 'Ruangan',
          buildingName: args?['buildingName'] ?? 'Gedung',
          floor: args?['floor'] ?? 'Lantai',
          capacity: args?['capacity'] ?? '0',
          imagePath:
              args?['imagePath'] ?? 'assets/images/ruangan_kls1.png',
        ),
      );
    }
    return null;
  },
);
  }
}
