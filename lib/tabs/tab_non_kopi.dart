import 'package:flutter/material.dart';
import '../pages/halaman_pesanan_detail.dart';

class TabNonKopi extends StatelessWidget {
  const TabNonKopi({super.key});

  final List menu = const [
    ["Matcha Latte", 25000, "Teh hijau jepang dengan susu"],
    ["Taro Milk", 20000, "Susu rasa taro yang manis"],
    ["Lemon Tea", 15000, "Teh segar dengan perasan lemon"],
    ["Chocolate Ice", 22000, "Cokelat premium dengan es"],
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: menu.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.teal.shade50, borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.local_drink, color: Color(0xFF009688), size: 30),
            ),
            title: Text(menu[index][0], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            subtitle: Text(menu[index][2]),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Rp ${menu[index][1]}", style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF009688))),
                const SizedBox(height: 4),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF009688),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    minimumSize: const Size(60, 30),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => 
                      DetailPesanan(namaMenu: menu[index][0], hargaSatuan: menu[index][1])));
                  },
                  child: const Text("Pesan", style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}