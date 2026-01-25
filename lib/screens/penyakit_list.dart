import 'package:flutter/material.dart';

class PenyakitList extends StatelessWidget {
  const PenyakitList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Penyakit")),
      body: const Center(
        child: Text("Halaman List Penyakit"),
      ),
    );
  }
}
