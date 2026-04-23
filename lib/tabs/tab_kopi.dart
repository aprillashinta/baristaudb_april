import 'package:flutter/material.dart';
import '../pages/halaman_pesanan_detail.dart';

class TabKopi extends StatelessWidget {
  const TabKopi({super.key});

  final List menuKopi = const [
    ["Americano", 15000, "Espresso dengan air panas"],
    ["Cafe Latte", 20000, "Espresso dengan susu steamed"],
    ["Cappuccino", 22000, "Espresso, susu, dan busa tebal"],
    ["Espresso", 12000, "Ekstrak kopi murni yang kuat"],
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: menuKopi.length,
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
              child: const Icon(Icons.coffee, color: Color(0xFF009688), size: 30),
            ),
            title: Text(menuKopi[index][0], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            subtitle: Text(menuKopi[index][2]),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Rp ${menuKopi[index][1]}", style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF009688))),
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
                      DetailPesanan(namaMenu: menuKopi[index][0], hargaSatuan: menuKopi[index][1])));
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