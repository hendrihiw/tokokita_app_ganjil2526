import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/produk.dart';
import 'produk_details.dart';
import 'produk_add.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  final ApiService api = ApiService();
  late Future<List<Produk>> futureProduk;

  @override
  void initState() {
    super.initState();
    futureProduk = api.fetchProduk();
  }

  // reload data ketika ada perubahan
  void _refreshData() {
    setState(() {
      futureProduk = api.fetchProduk();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Toko Kita")),

      body: FutureBuilder<List<Produk>>(
        future: futureProduk,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Tidak ada produk"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final produk = snapshot.data![index];
              return ListTile(
                title: Text(produk.namaProduk),
                subtitle: Text("Kode: ${produk.kodeProduk}"),
                trailing: Text("Rp ${produk.harga}"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailProdukPage(produk: produk),
                    ),
                  ).then((value) {
                    if (value == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Produk berhasil dihapus"),
                        ),
                      );
                      _refreshData();
                    }
                  });
                },
              );
            },
          );
        },
      ),

      // ============================================
      // 🔥 Floating Button untuk Tambah Produk
      // ============================================
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProdukAddPage()),
          ).then((value) {
            if (value == true) {
              _refreshData();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Produk berhasil ditambahkan")),
              );
            }
          });
        },
      ),
    );
  }
}
