import 'package:flutter/material.dart';

class Product {
  String nama;
  String deskripsi;
  String gambar;
  int harga;

  Product(this.nama, this.deskripsi, this.gambar, this.harga);
}

//model buat keranjang
class Keranjang with ChangeNotifier {
  List<Product> _items = [];

  List<Product> get items => _items;
  int get n => _items.length;

  void add(Product p) {
    _items.add(p);
    notifyListeners();
  }

  void remove(Product p) {
    _items.remove(p);
    notifyListeners();
  }
}
