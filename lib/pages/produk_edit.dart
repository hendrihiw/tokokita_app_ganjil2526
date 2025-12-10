import 'package:flutter/material.dart';
import '../models/produk.dart';
import '../services/api_service.dart';

class EditProdukPage extends StatefulWidget {
  final Produk produk;

  const EditProdukPage({super.key, required this.produk});

  @override
  State<EditProdukPage> createState() => _EditProdukPageState();
}

class _EditProdukPageState extends State<EditProdukPage> {
  late TextEditingController kodeController;
  late TextEditingController namaController;
  late TextEditingController hargaController;

  bool isLoading = false;
  final ApiService apiService = ApiService();

  @override
  void initState() {
    super.initState();
    kodeController = TextEditingController(text: widget.produk.kodeProduk);
    namaController = TextEditingController(text: widget.produk.namaProduk);
    hargaController = TextEditingController(
      text: widget.produk.harga.toString(),
    );
  }

  @override
  void dispose() {
    kodeController.dispose();
    namaController.dispose();
    hargaController.dispose();
    super.dispose();
  }

  Future<void> _simpanPerubahan() async {
    setState(() => isLoading = true);

    final data = {
      "kode_produk": kodeController.text,
      "nama_produk": namaController.text,
      "harga": int.tryParse(hargaController.text) ?? 0,
    };

    final success = await ApiService().updateProduk(widget.produk.id, data);

    setState(() => isLoading = false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Produk berhasil diperbarui")),
      );

      // Kembali ke halaman produkpage dengan status sukses
      Navigator.pop(context, true); // kembali dengan status sukses
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Gagal memperbarui produk")));
    }
  }

  // Setelah perubahan auto refresh di halaman deta

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Produk")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: kodeController,
              decoration: const InputDecoration(
                labelText: "Kode Produk",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Produk",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Harga",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _simpanPerubahan,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Simpan Perubahan"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
