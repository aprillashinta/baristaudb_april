import 'package:flutter/material.dart';
import '../pages/halaman_pesanan_detail.dart';

class TabKue extends StatelessWidget {
  const TabKue({super.key});

  final List menu = const [
    ["Cheese Cake", 30000, "Kue keju lembut khas UDB"],
    ["Croissant", 18000, "Roti mentega berlapis"],
    ["Brownies", 20000, "Cokelat panggang padat"],
    ["Red Velvet", 25000, "Kue merah mewah dengan cream"],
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
              child: const Icon(Icons.cake, color: Color(0xFF009688), size: 30),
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