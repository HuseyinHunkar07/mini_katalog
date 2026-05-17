class Urun {
  final int id;
  final String ad, slogan, aciklama, fiyat, birim, resim;
  final Map<String, dynamic> teknikOzellikler;

  Urun({
    required this.id,
    required this.ad,
    required this.slogan,
    required this.aciklama,
    required this.fiyat,
    required this.birim,
    required this.resim,
    required this.teknikOzellikler,
  });

  factory Urun.fromJson(Map<String, dynamic> json) {
    String rawImage = json['image'] ?? '';

    return Urun(
      id: json['id'] ?? 0,
      ad: json['name'] ?? '',
      slogan: json['tagline'] ?? '',
      aciklama: json['description'] ?? '',
      fiyat: json['price'] ?? '',
      birim: json['currency'] ?? '',
      resim: rawImage,
      teknikOzellikler: json['specs'] ?? {}, 
    );
  }
}