import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/input_gejala_screen.dart';
import 'screens/riwayat_screen.dart';
import 'screens/penyakit_list.dart';
import 'screens/gejala_list.dart';
import 'screens/obat_list.dart';
import 'screens/profil_screen.dart';
import 'screens/hasil_diagnosa_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Kesehatan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,

      // ROUTES APLIKASI
      routes: {
        '/': (context) => const HomeScreen(),
        '/input-gejala': (context) => const InputGejalaScreen(),
        '/riwayat': (context) => const RiwayatScreen(),
        '/penyakit': (context) => const PenyakitList(),
        '/gejala': (context) => const GejalaList(),
        '/obat': (context) => const ObatList(),
        '/profil': (context) => const ProfilScreen(),
        // route hasil diagnosa
        '/hasil-diagnosa': (context) => const HasilDiagnosaScreen(),
      },
    );
  }
}
