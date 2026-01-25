import 'package:flutter/material.dart';

class InputGejalaScreen extends StatefulWidget {
  const InputGejalaScreen({super.key});

  @override
  State<InputGejalaScreen> createState() => _InputGejalaScreenState();
}

class _InputGejalaScreenState extends State<InputGejalaScreen> {
  // daftar gejala contoh (nanti bisa diganti dari API)
  final List<String> _daftarGejala = [
    "Demam",
    "Batuk",
    "Pusing",
    "Mual",
    "Sesak napas",
    "Sakit tenggorokan",
    "Nyeri otot",
    "Lemas",
  ];

  // status checkbox
  late List<bool> _dipilih;

  @override
  void initState() {
    super.initState();
    _dipilih = List<bool>.filled(_daftarGejala.length, false);
  }

  void _prosesDiagnosa() {
    // ambil gejala yang terpilih
    List<String> gejalaTerpilih = [];
    for (int i = 0; i < _daftarGejala.length; i++) {
      if (_dipilih[i]) {
        gejalaTerpilih.add(_daftarGejala[i]);
      }
    }

    if (gejalaTerpilih.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pilih minimal satu gejala terlebih dahulu."),
        ),
      );
      return;
    }

    // kirim gejala ke halaman hasil diagnosa lewat arguments
    Navigator.pushNamed(
      context,
      '/hasil-diagnosa',
      arguments: gejalaTerpilih,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Input Gejala"),
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Pilih gejala yang Anda rasakan:",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          // LIST CHECKBOX GEJALA
          Expanded(
            child: ListView.builder(
              itemCount: _daftarGejala.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(_daftarGejala[index]),
                  value: _dipilih[index],
                  onChanged: (value) {
                    setState(() {
                      _dipilih[index] = value ?? false;
                    });
                  },
                );
              },
            ),
          ),

          // TOMBOL PROSES DIAGNOSA
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _prosesDiagnosa,
                icon: const Icon(Icons.search),
                label: const Text("Proses Diagnosa"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
