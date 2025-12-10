import 'package:flutter/material.dart';
import 'pages/produk_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';

// void main() {
//   runApp(
//     const MaterialApp(home: ProdukPage(), debugShowCheckedModeBanner: false),
//   );
// }

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/produk': (context) => const ProdukPage(),
      },
      home: const ProdukPage(),
    );
  }
}
