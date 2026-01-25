import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HasilDiagnosaScreen extends StatelessWidget {
  const HasilDiagnosaScreen({super.key});

  // ==============================
  // PROBABILITAS PRIOR
  // ==============================
  static const Map<String, double> prior = {
    "Flu": 0.4,
    "ISPA": 0.35,
    "Demam Berdarah": 0.25,
  };

  // ==============================
  // PROBABILITAS GEJALA | PENYAKIT
  // ==============================
  static const Map<String, Map<String, double>> likelihood = {
    "Flu": {
      "Demam": 0.8,
      "Batuk": 0.7,
      "Pilek": 0.9,
      "Pusing": 0.5,
      "Lemas": 0.6,
    },
    "ISPA": {
      "Batuk": 0.8,
      "Sesak napas": 0.75,
      "Demam": 0.5,
      "Sakit tenggorokan": 0.65,
    },
    "Demam Berdarah": {
      "Demam": 0.9,
      "Nyeri otot": 0.8,
      "Mual": 0.7,
      "Lemas": 0.6,
    },
  };

  // ==============================
  // REKOMENDASI OBAT
  // ==============================
  static const Map<String, List<String>> obatRekomendasi = {
    "Flu": [
      "Paracetamol",
      "Ibuprofen",
      "Obat Batuk",
      "Istirahat cukup",
    ],
    "ISPA": [
      "Paracetamol",
      "Antibiotik (resep dokter)",
      "Obat sesak napas",
    ],
    "Demam Berdarah": [
      "Paracetamol (aman)",
      "Oralit",
      "Cairan elektrolit",
      "Pantau trombosit",
    ],
  };

  // ==============================
  // HITUNG PROBABILITAS
  // ==============================
  Map<String, double> hitungProb(List<String> gejala) {
    Map<String, double> hasil = {};

    for (String penyakit in prior.keys) {
      double nilai = prior[penyakit]!;

      for (String g in gejala) {
        double p = likelihood[penyakit]?[g] ?? 0.1;
        nilai *= p;
      }

      hasil[penyakit] = nilai;
    }

    return hasil;
  }

  // NORMALISASI
  Map<String, double> normalisasi(Map<String, double> prob) {
    double total = prob.values.reduce((a, b) => a + b);
    return prob.map((key, value) => MapEntry(key, value / total));
  }

  // ==============================
  // SIMPAN KE DATABASE
  // ==============================
  Future<bool> simpanKeDatabase({
    required List<String> gejala,
    required String penyakit,
    required double probabilitas,
  }) async {
    final String apiURL = "http://10.0.2.2/api/simpan_riwayat"; // ganti URL API kamu

    final response = await http.post(
      Uri.parse(apiURL),
      body: {
        "gejala": jsonEncode(gejala),
        "penyakit": penyakit,
        "probabilitas": probabilitas.toString(),
      },
    );

    return response.statusCode == 200;
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    final List<String> gejalaDipilih =
        (args is List<String>) ? args : <String>[];

    final probAwal = hitungProb(gejalaDipilih);
    final probNormal = normalisasi(probAwal);

    String penyakitAkhir = "";
    double probTertinggi = -1;

    probNormal.forEach((p, nilai) {
      if (nilai > probTertinggi) {
        penyakitAkhir = p;
        probTertinggi = nilai;
      }
    });

    final List<String> obat = obatRekomendasi[penyakitAkhir] ?? ["-"];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Hasil Diagnosa (Naive Bayes)"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // =============================
              // GEJALA
              // =============================
              const Text(
                "Gejala yang Dipilih:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Wrap(
                spacing: 8,
                children: gejalaDipilih.map((g) => Chip(label: Text(g))).toList(),
              ),
              const SizedBox(height: 20),

              // =============================
              // HASIL DIAGNOSA
              // =============================
              const Text(
                "Penyakit Paling Mungkin:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              Text(
                "$penyakitAkhir (${(probTertinggi * 100).toStringAsFixed(2)}%)",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 20),

              // =============================
              // REKOMENDASI OBAT
              // =============================
              const Text(
                "Rekomendasi Obat:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: obat.map((o) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("• "),
                      Expanded(child: Text(o)),
                    ],
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              // =============================
              // PROBABILITAS SETIAP PENYAKIT
              // =============================
              const Text(
                "Probabilitas Semua Penyakit:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              Column(
                children: probNormal.entries.map((e) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.analytics),
                      title: Text(e.key),
                      trailing: Text(
                        "${(e.value * 100).toStringAsFixed(2)}%",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 25),

              // =============================
              // CATATAN
              // =============================
              const Text(
                "Catatan:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                "• Probabilitas telah dinormalisasi sehingga total = 100%.\n"
                "• Metode Naive Bayes digunakan untuk menentukan penyakit paling mungkin.\n"
                "• Hasil diagnosa ini hanya prediksi dan bukan pengganti konsultasi medis.",
                style: TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 25),

              // =============================
              // TOMBOL SIMPAN DATABASE
              // =============================
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Simpan ke Database"),
                  onPressed: () async {
                    bool sukses = await simpanKeDatabase(
                      gejala: gejalaDipilih,
                      penyakit: penyakitAkhir,
                      probabilitas: probTertinggi,
                    );

                    if (sukses) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Data berhasil disimpan!"),
                          backgroundColor: Colors.green,
                        ),
                      );

                      Future.delayed(const Duration(seconds: 1), () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          "/",
                          (route) => false,
                        );
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Gagal menyimpan data."),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
