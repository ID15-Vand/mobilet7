import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:t7/Model/product.dart';
import 'package:t7/Screen/halaman_keranjang.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Keranjang(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: "Aplikasi Belanja",
      home: HalamanBelanja(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HalamanBelanja extends StatelessWidget {
  const HalamanBelanja({super.key});

  @override
  Widget build(BuildContext context) {
    List<Product> produk = [
        Product(
          "Monitor",
          "Monitor IPS 27 inci dengan resolusi Full HD, warna akurat, dan refresh rate tinggi. Cocok untuk gaming, desain grafis, maupun pekerjaan kantor.",
          "https://images.unsplash.com/photo-1551645120-d70bfe84c826?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          2100000,
        ),

        Product(
          "Keyboard",
          "Mechanical RGB keyboard",
          "https://plus.unsplash.com/premium_photo-1664194583917-b0ba07c4ce2a?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          350000,
        ),
        Product(
          "Mouse Gaming 7200 DPI",
          "Mouse gaming ergonomis dengan DPI hingga 7200, 6 tombol fungsi, dan pencahayaan LED RGB. Presisi tinggi dan nyaman digunakan.",
          "https://images.unsplash.com/photo-1756928626912-17d51297f43d?q=80&w=1331&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          120000,
        ),
        Product(
          "PC Desktop i5 + GTX 1650",
          "PC rakitan dengan Intel Core i5, RAM 16GB, SSD 512GB, dan VGA GTX 1650. Performa tinggi untuk gaming ringan, editing, dan produktivitas.",
          "https://images.unsplash.com/photo-1684703153840-c26fe3056c41?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          7500000,
        ),
        Product(
          "Headset Gaming Surround",
          "Headset dengan suara surround, microphone noise-canceling, dan bantalan empuk. Nyaman untuk bermain dan meeting online.",
          "https://images.unsplash.com/photo-1700087151960-178ea946e608?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
          250000,
        ),
      ];


    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text("Toko Elektronik"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          Consumer<Keranjang>(
            builder: (context, value, child) {
              return Badge(
                label: Text(value.n.toString()),
                child: IconButton(
                  icon: Icon(Icons.shopping_cart),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => HalamanKeranjang()),
                    );
                  },
                ),
              );
            },
          )
        ],
      ),
      body: ListView.builder(
        itemCount: produk.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 5,
            child: Column(
              children: [
                ClipRRect(
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(15)),
                  child: Image.network(
                    produk[index].gambar,
                    height: 170,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                ListTile(
                  title: Text(
                    produk[index].nama,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(produk[index].deskripsi),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Rp ${produk[index].harga}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          Provider.of<Keranjang>(context, listen: false)
                              .add(produk[index]);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("${produk[index].nama} ditambahkan"),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        icon: Icon(Icons.add_shopping_cart),
                        label: Text("Tambah"),
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white12),
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
