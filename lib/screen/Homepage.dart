import 'package:flutter/material.dart';
import 'package:routing/model/makanan.dart';
import 'package:routing/screen/halamandetail.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    var menus = Makanan();
    return Scaffold(
      appBar: AppBar(
        title: Text("Halaman Utama")
        ),

      body: ListView.builder(
        itemCount: menus.menu.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(menus.menu[index]),
              subtitle: Text(menus.harga[index].toString()),
              onTap: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => HalamanDetail(
                      menu: menus.menu[index], 
                      harga: menus.harga[index]
                      ),
                    )
                  );
              },
            ),

          );
      }
     ),
    );
  }
}
