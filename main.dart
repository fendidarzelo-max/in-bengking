import 'package:flutter/material.dart';

void main() {
  runApp(const UTSMobileBanking());
}

class UTSMobileBanking extends StatelessWidget {
  const UTSMobileBanking({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BRImo Fendy dz',
      theme: ThemeData(fontFamily: 'sans-serif'),
      home: const HalamanUtamaBRImo(),
    );
  }
}

class HalamanUtamaBRImo extends StatelessWidget {
  const HalamanUtamaBRImo({super.key});

  static const Color biruTua = Color(0xFF014A94);
  static const Color biruMudaLogo = Color(0xFF00AEEF);
  static const Color latarAbu = Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    
    final jam = DateTime.now().hour;
    String sapaan = (jam < 11) ? "Selamat Pagi," : (jam < 15) ? "Selamat Siang," : (jam < 18) ? "Selamat Sore," : "Selamat Malam,";

    return Scaffold(
      backgroundColor: latarAbu,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
      
              _buildHeader(sapaan),
              const SizedBox(height: 20),

       
              _buildKartuUtama(),
              const SizedBox(height: 25),

              _buildSearchBar(),
              const SizedBox(height: 25),


              _buildMenuGrid(),
              const SizedBox(height: 20),

              _buildCatatanKeuangan(),
            ],
          ),
        ),
      ),
    );
  }

 
  Widget _buildHeader(String sapaan) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(sapaan, style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const Text("FENDY", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: biruTua)),
          ],
        ),
        const CircleAvatar(backgroundColor: biruTua, child: Icon(Icons.person, color: Colors.white)),
      ],
    );
  }

  Widget _buildKartuUtama() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: biruTua,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Saldo Rekening Utama", style: TextStyle(color: Colors.white70, fontSize: 12)),
              Icon(Icons.visibility_off, color: Colors.white70, size: 20),
            ],
          ),
          const SizedBox(height: 8),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Rp 3.500.000", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          ),
          const Divider(color: Colors.white24, height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Semua Rekeningmu", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
              Icon(Icons.chevron_right, color: Colors.white),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _itemMenuPutih(Icons.swap_horiz, "Transfer"),
              _itemMenuPutih(Icons.receipt_long, "BRIVA"),
              _itemMenuPutih(Icons.account_balance_wallet, "E Wallet"),
              _itemMenuPutih(Icons.phone_android, "Pulsa/Data"),
            ],
          )
        ],
      ),
    );
  }

  Widget _itemMenuPutih(IconData ikon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
          child: Icon(ikon, color: Colors.white, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 11)),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: 50,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(25), border: Border.all(color: Colors.grey.shade200)),
      child: Row(
        children: const [
          Icon(Icons.search, color: biruTua),
          SizedBox(width: 10),
          Text("Cari Fitur", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildMenuGrid() {
    final List<Map<String, dynamic>> fitur = [
      {'icon': Icons.account_balance_wallet, 'label': 'Top Up', 'color': Colors.green},
      {'icon': Icons.receipt, 'label': 'Tagihan', 'color': Colors.teal},
      {'icon': Icons.atm, 'label': 'Tarik Tunai', 'color': Colors.blue},
      {'icon': Icons.shopping_bag, 'label': 'Lifestyle', 'color': Colors.pink},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: fitur.map((data) {
        return Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: (data['color'] as Color).withOpacity(0.1),
              child: Icon(data['icon'], color: data['color'], size: 28),
            ),
            const SizedBox(height: 8),
            Text(data['label'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildCatatanKeuangan() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Catatan Keuangan", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text("Sembunyikan", style: TextStyle(color: biruTua, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoArus("Pemasukan", "Rp 586.000", Colors.green),
              _infoArus("Pengeluaran", "-Rp 865.000", Colors.red),
            ],
          )
        ],
      ),
    );
  }

  Widget _infoArus(String label, String nominal, Color warna) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        Text(nominal, style: TextStyle(color: warna, fontWeight: FontWeight.bold, fontSize: 14)),
      ],
    );
  }
}