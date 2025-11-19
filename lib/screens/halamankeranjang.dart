import 'package:flutter/material.dart';
import 'package:tugas7/models/keranjang.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang Kamu"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Consumer<Keranjang>(
        builder: (context, keranjang, child) {
          if (keranjang.isiKeranjang.isEmpty) {
            return const Center(
              child: Text("Keranjang Kamu Kosong"),
            );
          }

          return ListView.builder(
            itemCount: keranjang.isiKeranjang.length,
            itemBuilder: (context, index) {
              final barang = keranjang.isiKeranjang[index];

              return ListTile(
                title: Text(barang.nama),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    keranjang.hapus(barang);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
