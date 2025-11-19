import 'package:flutter/material.dart';
import 'package:tugas5/models/buku.dart';
import 'package:tugas5/pages/detailpage.dart'; 

Widget buildListView(BuildContext context) {
  Buku data = Buku();
  return ListView.builder(
    itemCount: data.dataBuku.length,
    itemBuilder: (context, index) {
      final item = data.dataBuku[index];
      return Card(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailPage(
                  judul: item['judul']!,
                  gambar: item['gambar']!,
                ),
              ),
            );
          },
          leading: Image.network(
            item['gambar']!,
            width: 70,
            fit: BoxFit.cover,
          ),
          title: Text(item['judul'] ?? 'Judul Tidak Ada'),
        ),
      );
    },
  );
}
