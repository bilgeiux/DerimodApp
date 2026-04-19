import 'package:flutter/material.dart';
import 'models/urun.dart';
import 'urun_detay.dart';

class UrunListesi extends StatelessWidget {
  final String kategoriAdi;
  const UrunListesi({super.key, required this.kategoriAdi});

  @override
  Widget build(BuildContext context) {
    List<Urun> urunler = _verileriHazirla(kategoriAdi);

    return Scaffold(
      appBar: AppBar(title: Text(kategoriAdi)),
      body: ListView.separated(
        itemCount: urunler.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final urun = urunler[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
            leading: Image.asset(
              urun.fotograf,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
            title: Text(
              urun.ad,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              "${urun.fiyat} TL",
              style: const TextStyle(
                color: Color.fromARGB(136, 8, 0, 0),
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: const Icon(Icons.add_shopping_cart, size: 20),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => UrunDetay(urun: urun)),
              );
            },
          );
        },
      ),
    );
  }

  List<Urun> _verileriHazirla(String kategori) {
    if (kategori == "BOT") {
      return [
        Urun(
          ad: "Kadın Siyah Fermuarlı Deri Bot",
          aciklama:
              "Derimod’un Zarifliği ve Şıklığı bir arada sunan Kadın Siyah Fermuarlı Deri Bot ile tarzınızı konuşturun. ",
          fiyat: 6199,
          fotograf: "assets/bot1.jpg",
        ),
        Urun(
          ad: "Kadın Siyah Fermuarlı Kalın Topuklu Deri Bot",
          aciklama:
              "Siyah kadın fermuarlı kalın topuklu deri bot modeli, soğuk hava koşullarında hem şıklık hem de sıcaklık arayanlar için tasarlanmıştır. Vidala deri malzemeden üretilen bot, parlak ve pürüzsüz yüzey dokusuyla dikkat çeker. Sivri burun formu ve zarif hatlı tasarım, modern kadının günlük şıklığını destekler.",
          fiyat: 7749,
          fotograf: "assets/bot2.jpg",
        ),
        Urun(
          ad: "Erkek Kahverengi Fermuarlı Deri Casual Bot",
          aciklama:
              "Derimod’un Zarifliği ve Şıklığı bir arada sunan Erkek Kahverengi Fermuarlı Deri Casual Bot ile tarzınızı konuşturun.",
          fiyat: 4199,
          fotograf: "assets/bot3.jpg",
        ),
        Urun(
          ad: "Kadın Siyah Kalın Topuklu Deri Chelsea Bot",
          aciklama:
              "Derimod’un Zarifliği ve Şıklığı bir arada sunan Kadın Siyah Kalın Topuklu Deri Chelsea Bot ile tarzınızı konuşturun.",
          fiyat: 4699,
          fotograf: "assets/bot4.jpg",
        ),
      ];
    } else if (kategori == "ÇANTA") {
      return [
        Urun(
          ad: "Kadın Taba Uzun Askılı Omuz Çantası",
          aciklama:
              "Derimod’un Zarifliği ve Şıklığı bir arada sunan Kadın Taba Uzun Askılı Omuz Çantası ile tarzınızı konuşturun.",
          fiyat: 5249,
          fotograf: "assets/canta1.jpg",
        ),
        Urun(
          ad: "Kadın Siyah Uzun Askılı Klasik Kol Çantası",
          aciklama:
              "Derimod’un Zarifliği ve Şıklığı bir arada sunan Kadın Siyah Uzun Askılı Klasik Kol Çantası ile tarzınızı konuşturun. ",
          fiyat: 3799,
          fotograf: "assets/canta2.jpg",
        ),
        Urun(
          ad: "Erkek Siyah Çapraz Çanta",
          aciklama:
              "Derimod’un Zarif ve Şıklığı bir arada sunan Erkek Siyah Çapraz Çanta ürünü ile tarzınızı konuşturun.",
          fiyat: 2999,
          fotograf: "assets/canta3.jpg",
        ),
        Urun(
          ad: "Kadın Siyah Uzun Askılı Omuz Çantası",
          aciklama:
              "Derimod’un Zarifliği ve Şıklığı bir arada sunan Kadın Siyah Uzun Askılı Omuz Çantası ile tarzınızı konuşturun.",
          fiyat: 4299,
          fotograf: "assets/canta4.jpg",
        ),
      ];
    } else {
      return [
        Urun(
          ad: "Kadın Siyah Topuklu Deri Stiletto",
          aciklama:
              "Derimod’un Zarif ve Şıklığı bir arada sunan Kadın Siyah Topuklu Deri Stiletto ile tarzınızı konuşturun.",
          fiyat: 6499,
          fotograf: "assets/topuklu1.jpg",
        ),
        Urun(
          ad: "Kadın Siyah Bilekten Bantlı Taşlı Yüksek İnce Topuklu Ayakkabı",
          aciklama:
              "Derimod Kadın Siyah Bilekten Bantlı Taşlı Yüksek İnce Topuklu Ayakkabı 25SFE493514",
          fiyat: 2099,
          fotograf: "assets/topuklu2.jpg",
        ),
        Urun(
          ad: "Kadın Bordo Bilekten Tokalı Platform Yüksek Topuklu Rugan Deri Ayakkabı",
          aciklama:
              "Bordo rengi kadın yüksek topuklu ayakkabısı, sonbahar döneminin en dikkat çekici ve şık tercihleri arasında yer alır. Rugan deri malzemeden üretilen platform stiletto ayakkabı, 13 cm topuk yüksekliği ile zarif duruşu desteklerken, bilek bölgesindeki ayarlanabilir toka detayı hem güvenli oturum hem de estetik bir görünüm sağlar. Parlak rugan deri yüzey dokusu, ışığı yansıtarak ayakkabıya lüks bir karakter kazandırır ve bordo rengin derinliğini öne çıkarır.",
          fiyat: 3599,
          fotograf: "assets/topuklu3.jpg",
        ),
        Urun(
          ad: "Kadın Gri Taşlı Arkası Açık İnce Topuklu Ayakkabı",
          aciklama: "Kadın Gri Taşlı Arkası Açık İnce Topuklu Ayakkabı",
          fiyat: 4499,
          fotograf: "assets/topuklu4.jpg",
        ),
      ];
    }
  }
}
