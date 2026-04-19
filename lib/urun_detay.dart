import 'package:flutter/material.dart';
import 'models/urun.dart';

class UrunDetay extends StatelessWidget {
  final Urun urun;
  const UrunDetay({super.key, required this.urun});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DERİMOD")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(
              urun.fotograf,
              width: double.infinity,
              height: 450,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    urun.ad,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${urun.fiyat} TL",
                    style: const TextStyle(
                      fontSize: 22,
                      color: Color.fromARGB(183, 8, 0, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(height: 40),
                  const Text(
                    "ÜRÜN AÇIKLAMASI",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    urun.aciklama,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                      ),
                      child: const Text(
                        "SEPETE EKLE",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
