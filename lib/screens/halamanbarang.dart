import 'package:flutter/material.dart';
import 'package:tugas7/models/barang.dart';
import 'package:tugas7/models/keranjang.dart';
import 'package:tugas7/screens/halamankeranjang.dart';
import 'package:provider/provider.dart';

class HalamanBarang extends StatelessWidget {
  const HalamanBarang({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Barang> listBarang = [
        Barang('Sendal'),
        Barang('Sepatu'),
        Barang('Kaos Kaki'),
        Barang('Sabuk'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text('Daftar Barang'),
        backgroundColor: Colors.blueAccent,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 20),
            child: Consumer<Keranjang>(
              builder: (context, value, child){
                return Badge(
                  label: Text('${value.totalIsi}'),
                  isLabelVisible: value.totalIsi > 0,
                  child: IconButton(
                    onPressed: (){
                      Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (context) => HalamanKeranjang())
                        );
                    }, 
                    icon: Icon(Icons.shopping_basket)
                    ),
                );
              },
              ),
            )
        ],
      ),
      body: ListView.builder(
        itemCount: listBarang.length,
        itemBuilder: (context, index) {
          final bar = listBarang[index];
          return ListTile(
            title: Text(bar.nama),
            trailing: IconButton(
              onPressed: (){
                Provider.of<Keranjang>(context, listen: false).tambah(bar);
              }, 
              icon: Icon(Icons.add)
              ),
          );
        },
      ),
    );
  }
}