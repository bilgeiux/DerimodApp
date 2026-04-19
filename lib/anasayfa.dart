import 'package:flutter/material.dart';
import 'urun_listesi.dart';

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DERİMOD')),
      body: Column(
        children: [
          Image.asset(
            'assets/anasa.jpg',
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 20),
          const Text(
            "KOLEKSİYONLAR",
            style: TextStyle(letterSpacing: 1, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _kategoriButonu(context, "TOPUKLU AYAKKABI"),
                _kategoriButonu(context, "BOT"),
                _kategoriButonu(context, "ÇANTA"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kategoriButonu(BuildContext context, String baslik) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UrunListesi(kategoriAdi: baslik),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 22),
          decoration: BoxDecoration(border: Border.all(color: Colors.black12)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                baslik,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
