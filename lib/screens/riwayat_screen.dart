import 'package:flutter/material.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // contoh data dummy riwayat
    final List<Map<String, String>> riwayat = [
      {
        "tanggal": "2025-12-01",
        "penyakit": "Flu / ISPA",
        "gejala": "Demam, Batuk, Pusing",
      },
      {
        "tanggal": "2025-12-03",
        "penyakit": "ISPA Ringan",
        "gejala": "Batuk, Sesak napas",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Diagnosa"),
      ),
      body: riwayat.isEmpty
          ? const Center(
              child: Text("Belum ada riwayat diagnosa."),
            )
          : ListView.builder(
              itemCount: riwayat.length,
              itemBuilder: (context, index) {
                final item = riwayat[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: const Icon(Icons.history),
                    title: Text(item["penyakit"] ?? "-"),
                    subtitle: Text(
                        "Gejala: ${item["gejala"]}\nTanggal: ${item["tanggal"]}"),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
