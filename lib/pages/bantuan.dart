import 'package:flutter/material.dart';

class BantuanPage extends StatelessWidget {
  const BantuanPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bantuan"), backgroundColor: const Color(0xFF009688), foregroundColor: Colors.white),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text("Silakan hubungi admin Barista UDB di meja prodi jika ada kendala sistem."),
      ),
    );
  }
}