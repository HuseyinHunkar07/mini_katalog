import 'package:flutter/material.dart';
import '../models/urun_model.dart';

class SepetSayfasi extends StatefulWidget {
  final List<Urun> sepetListesi;
  final VoidCallback onSepetGuncellendi;

  const SepetSayfasi({super.key, required this.sepetListesi, required this.onSepetGuncellendi});

  @override
  State<SepetSayfasi> createState() => _SepetSayfasiState();
}

class _SepetSayfasiState extends State<SepetSayfasi> {
  double _toplamHesapla() {
    double toplam = 0;
    for (var urun in widget.sepetListesi) {
      toplam += double.tryParse(urun.fiyat) ?? 0;
    }
    return toplam;
  }

  @override
  Widget build(BuildContext context) {
    double toplamTutar = _toplamHesapla();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("My Cart", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: widget.sepetListesi.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_bag_outlined, size: 80, color: Colors.grey),
                  SizedBox(height: 15),
                  Text("Your cart is empty!", style: TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.bold)),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.sepetListesi.length,
                    itemBuilder: (context, index) {
                      final urun = widget.sepetListesi[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.grey[50],
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.grey[200]!),
                          ),
                          child: ListTile(
                            leading: Image.network(urun.resim, width: 50, height: 50, fit: BoxFit.contain,
                              errorBuilder: (c, e, s) => const Icon(Icons.image_not_supported)),
                            title: Text(urun.ad, style: const TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text("${urun.fiyat} ${urun.birim}", style: const TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
                            trailing: IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red),
                              onPressed: () {
                                setState(() => widget.sepetListesi.removeAt(index));
                                widget.onSepetGuncellendi();
                              },
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(30), topRight: Radius.circular(30)),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, spreadRadius: 2)],
                  ),
                  child: SafeArea(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Total:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                            Text("$toplamTutar USD", style: const TextStyle(fontSize: 22, color: Colors.indigo, fontWeight: FontWeight.w900)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (c) => AlertDialog(
                                title: const Text("Order Successful!"),
                                content: const Text("Thank you for your purchase. Your order has been placed."),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      setState(() => widget.sepetListesi.clear());
                                      widget.onSepetGuncellendi();
                                      Navigator.pop(c);
                                      Navigator.pop(context);
                                    },
                                    child: const Text("OK"),
                                  )
                                ],
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            minimumSize: const Size(double.infinity, 60),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          ),
                          child: const Text("Checkout", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}