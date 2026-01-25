import 'package:flutter/material.dart';

class GejalaList extends StatelessWidget {
  const GejalaList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Gejala")),
      body: const Center(
        child: Text("Halaman List Gejala"),
      ),
    );
  }
}
