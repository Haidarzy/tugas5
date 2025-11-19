import 'package:flutter/material.dart';
import 'package:tugas5/widgets/gridview.dart';
import 'package:tugas5/widgets/listview.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Catalog Buku'),
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'ListView'),
              Tab(icon: Icon(Icons.grid_on), text: 'GridView'),
            ],
          ),
        ),
        body: TabBarView(children: [
          buildListView(context), 
          buildGridView(context),
          ]
        ),
      ),
    );
  }
}
