import 'package:flutter/material.dart';
import 'views/anasayfa.dart'; // Ana sayfayı buradan içeri alıyoruz

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MiniKatalogAnaSayfa(),
  ));
}