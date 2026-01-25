import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // =======================
              // GREETING HEADER
              // =======================
              const Text(
                "Halo, Selamat Datang 👋",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),
              Text(
                "Aplikasi Identifikasi Penyakit & Rekomendasi Obat",
                style: TextStyle(color: Colors.grey[700]),
              ),

              const SizedBox(height: 20),

              // =======================
              // HEALTH BANNER
              // =======================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue[600],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Tips Kesehatan Hari Ini",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Minum air putih minimal 8 gelas sehari untuk menjaga kesehatan tubuh.",
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // =======================
              // MENU SECTION TITLE
              // =======================
              const Text(
                "Menu Utama",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // =======================
              // GRID MENU MODERN
              // =======================
              GridView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.15,
                ),
                children: [
                  buildMenu(
                    context,
                    title: "Input Gejala",
                    icon: Icons.health_and_safety,
                    color: Colors.blue,
                    route: "/input-gejala",
                  ),
                  buildMenu(
                    context,
                    title: "Riwayat Diagnosa",
                    icon: Icons.history,
                    color: Colors.orange,
                    route: "/riwayat",
                  ),
                  buildMenu(
                    context,
                    title: "Data Penyakit",
                    icon: Icons.medical_information,
                    color: Colors.red,
                    route: "/penyakit",
                  ),
                  buildMenu(
                    context,
                    title: "Data Gejala",
                    icon: Icons.list_alt,
                    color: Colors.green,
                    route: "/gejala",
                  ),
                  buildMenu(
                    context,
                    title: "Data Obat",
                    icon: Icons.medication,
                    color: Colors.purple,
                    route: "/obat",
                  ),
                  buildMenu(
                    context,
                    title: "Profil Pengguna",
                    icon: Icons.person,
                    color: Colors.teal,
                    route: "/profil",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // =======================
  // WIDGET MENU MODERN
  // =======================
  Widget buildMenu(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(18),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color,
              child: Icon(icon, size: 30, color: Colors.white),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            )
          ],
        ),
      ),
    );
  }
}
