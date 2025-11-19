import 'package:flutter/material.dart';
import 'package:tugas7/models/keranjang.dart';
import 'package:tugas7/screens/halamanbarang.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create : (context) => Keranjang(),
      child: const myApp(),
    )
  );
}

class myApp extends StatelessWidget {
  const myApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Provider',
      home: HalamanBarang(),
      debugShowCheckedModeBanner: false,
    );
  }
}