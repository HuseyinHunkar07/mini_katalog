import 'package:flutter/material.dart';
import '../models/urun_model.dart';

class DetaySayfasi extends StatelessWidget {
  final Urun urun;
  final Function(Urun) onSepeteEkle;

  const DetaySayfasi({super.key, required this.urun, required this.onSepeteEkle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(urun.ad), backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 0),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              color: Colors.grey[50],
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Image.network(urun.resim, height: 250, fit: BoxFit.contain,
                errorBuilder: (c, e, s) => const Icon(Icons.image_not_supported, size: 100, color: Colors.grey)),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(urun.ad, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text("${urun.fiyat} ${urun.birim}", style: const TextStyle(fontSize: 24, color: Colors.indigo, fontWeight: FontWeight.w800)),
                  const Divider(height: 40),
                  const Text("Description", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(urun.aciklama, style: const TextStyle(color: Colors.black54, height: 1.5)),
                  const SizedBox(height: 30),
                  const Text("Specifications", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...urun.teknikOzellikler.entries.map((entry) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Text("${entry.key}: ", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
                        Text(entry.value.toString()),
                      ],
                    ),
                  )).toList(),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      onSepeteEkle(urun);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text("${urun.ad} added to cart!"),
                        duration: const Duration(seconds: 1),
                      ));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 60),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text("Add to Cart", style: TextStyle(color: Colors.white, fontSize: 18)),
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