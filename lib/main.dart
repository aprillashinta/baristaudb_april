import 'package:flutter/material.dart';
import 'tabs/tab_kopi.dart';
import 'tabs/tab_non_kopi.dart';
import 'tabs/tab_kue.dart';
import 'pages/history_pesanan.dart';
import 'pages/bantuan.dart';
import 'pages/tentang.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final Color temaUtama = const Color(0xFF009688); // Warna Teal Fresh

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Barista UDB", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
          backgroundColor: temaUtama,
          elevation: 2,
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [
              Tab(text: "Coffee", icon: Icon(Icons.coffee)),
              Tab(text: "NonCoffee", icon: Icon(Icons.local_drink)),
              Tab(text: "Cake", icon: Icon(Icons.cake)),
            ],
          ),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              UserAccountsDrawerHeader(
                decoration: BoxDecoration(color: temaUtama),
                accountName: const Text("Aprilla Shinta", style: TextStyle(fontWeight: FontWeight.bold)),
                accountEmail: const Text("240101065"),
                currentAccountPicture: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Color(0xFF009688), size: 45),
                ),
                otherAccountsPictures: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _buildDrawerItem(Icons.history, "History Pesanan", context, const HistoryPesanan()),
                    _buildDrawerItem(Icons.help_outline, "Bantuan", context, const BantuanPage()),
                    _buildDrawerItem(Icons.info_outline, "Tentang", context, const TentangPage()),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text("v1.0.0", style: TextStyle(color: Colors.grey)),
              )
            ],
          ),
        ),
        body: const TabBarView(
          children: [TabKopi(), TabNonKopi(), TabKue()],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, BuildContext context, Widget target) {
    return ListTile(
      leading: Icon(icon, color: temaUtama),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (context) => target));
      },
    );
  }
}