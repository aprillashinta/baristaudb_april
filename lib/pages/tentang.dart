import 'package:flutter/material.dart';

class TentangPage extends StatelessWidget {
  const TentangPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tentang"), backgroundColor: const Color(0xFF009688), foregroundColor: Colors.white),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.local_cafe, size: 80, color: Color(0xFF009688)),
            SizedBox(height: 20),
            Text("E-Katalog Barista UDB", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("Aplikasi pemesanan kafe kampus v1.0.0"),
          ],
        ),
      ),
    );
  }
}