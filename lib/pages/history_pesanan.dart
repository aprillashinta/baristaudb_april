import 'package:flutter/material.dart';

class HistoryPesanan extends StatelessWidget {
  const HistoryPesanan({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat"), backgroundColor: const Color(0xFF009688), foregroundColor: Colors.white),
      body: const Center(child: Text("Belum ada riwayat pesanan")),
    );
  }
}