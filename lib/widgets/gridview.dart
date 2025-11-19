import 'package:flutter/material.dart';
import 'package:tugas5/models/buku.dart';
import 'package:tugas5/pages/detailpage.dart';

Widget buildGridView(BuildContext context) {
  Buku data = Buku();
  return GridView.builder(
    itemCount: data.dataBuku.length,
    padding: EdgeInsets.all(10),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 10,
      mainAxisSpacing: 15,
    ),
    itemBuilder: (context, index) {
      final item = data.dataBuku[index];
      return InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  DetailPage(judul: item['judul']!, gambar: item['gambar']!),
            ),
          );
        },
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.network(item['gambar']!, fit: BoxFit.cover),
              ),
              Text(item['judul']!, textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    },
  );
}
