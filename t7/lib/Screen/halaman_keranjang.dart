import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:t7/Model/product.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Keranjang Belanja"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Consumer<Keranjang>(
        builder: (context, keranjang, child) {
          if (keranjang.items.isEmpty) {
            return Center(
              child: Text(
                "Keranjang masih kosong",
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: keranjang.items.length,
                  itemBuilder: (context, index) {
                    var p = keranjang.items[index];
                    return Card(
                      margin: EdgeInsets.all(10),
                      elevation: 4,
                      child: ListTile(
                        leading: Image.network(
                          p.gambar,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                        title: Text(
                          p.nama,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text("Rp ${p.harga}"),
                        trailing: IconButton(
                          icon: Icon(Icons.delete, color: Colors.grey),
                          onPressed: () {
                            keranjang.remove(p);
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
              Card(
                margin: EdgeInsets.all(12),
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Total Harga
                      Text(
                        "Total: Rp ${keranjang.items.fold(0, (t, item) => t + item.harga)}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Fitur bayar belum dibuat")),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding:
                              EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(
                          "Bayar",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
