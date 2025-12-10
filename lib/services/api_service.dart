import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produk.dart';

class ApiService {
  //Ini untuk emulator Android
  //final String baseUrl = "http://10.0.2.2:8000/api";

  //Ini untuk Edge Developer
  final String baseUrl = "http://127.0.0.1:8000/api";

  // API Untuk menampilkan data produk
  Future<List<Produk>> fetchProduk() async {
    final response = await http.get(Uri.parse('$baseUrl/produk'));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((item) => Produk.fromJson(item)).toList();
    } else {
      throw Exception("Gagal memuat produk");
    }
  }

  // API Untuk menambahkan produk
  Future<bool> addProduk(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse('$baseUrl/produk'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    return response.statusCode == 201;
  }

  // API Untuk menghapus produk
  Future<bool> deleteProduk(int id) async {
    final response = await http.delete(Uri.parse('$baseUrl/produk/$id'));

    return response.statusCode == 200;
  }

  // API Untuk mengupdate produk
  Future<bool> updateProduk(int id, Map<String, dynamic> data) async {
    final response = await http.put(
      Uri.parse('$baseUrl/produk/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );

    return response.statusCode == 200;
  }
}
