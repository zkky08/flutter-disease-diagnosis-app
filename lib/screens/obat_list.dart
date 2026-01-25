import 'package:flutter/material.dart';

class ObatList extends StatelessWidget {
  const ObatList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Obat")),
      body: const Center(
        child: Text("Halaman List Obat"),
      ),
    );
  }
}
