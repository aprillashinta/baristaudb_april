import 'package:flutter/material.dart';

class DetailPesanan extends StatefulWidget {
  final String namaMenu;
  final int hargaSatuan;

  const DetailPesanan({super.key, required this.namaMenu, required this.hargaSatuan});

  @override
  State<DetailPesanan> createState() => _DetailPesananState();
}

class _DetailPesananState extends State<DetailPesanan> {
  int kuantitas = 1;
  final Color temaUtama = const Color(0xFF009688);

  @override
  Widget build(BuildContext context) {
    int totalHarga = kuantitas * widget.hargaSatuan;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("Detail Pesanan", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: temaUtama,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Gambar & Info Utama
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
                    ),
                    child: Column(
                      children: [
                        Icon(Icons.restaurant_menu, size: 80, color: temaUtama),
                        const SizedBox(height: 20),
                        Text(widget.namaMenu, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Text("Rp ${widget.hargaSatuan} / porsi", style: TextStyle(fontSize: 16, color: Colors.grey.shade600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // Card Kontrol Kuantitas
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("Jumlah Pesanan", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        Row(
                          children: [
                            _buildCircleBtn(Icons.remove, () => setState(() => kuantitas > 1 ? kuantitas-- : null)),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Text("$kuantitas", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                            ),
                            _buildCircleBtn(Icons.add, () => setState(() => kuantitas++)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Catatan (Opsional)
                  TextField(
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: "Tambah catatan (misal: Kurangi gula...)",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Bottom Bar Checkout
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text("Total Estimasi", style: TextStyle(color: Colors.grey)),
                    Text("Rp $totalHarga", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: temaUtama)),
                  ],
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: temaUtama,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Pesanan ${widget.namaMenu} dikonfirmasi"), backgroundColor: temaUtama),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text("Konfirmasi", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleBtn(IconData icon, VoidCallback action) {
    return InkWell(
      onTap: action,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: temaUtama.withOpacity(0.1), shape: BoxShape.circle),
        child: Icon(icon, color: temaUtama),
      ),
    );
  }
}